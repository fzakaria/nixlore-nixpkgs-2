From: "Parthiv Seetharaman" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Attempt at a nixos test for the module
Date: Thu, 25 Feb 2021 22:37:06 +0000
Message-ID: <114419.patch.b5176b5d4bf4@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419/commits/b5176b5d4bf4a6f02b3fdf63e07219620616b2f8
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/matrix-appservices/default.nix       |  14 +-
 nixos/tests/matrix-appservices.nix            | 121 ++++++++++++++++++
 2 files changed, 129 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/matrix-appservices.nix

diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
index 181ef49bf27c..a368365735f2 100644
--- a/nixos/modules/services/misc/matrix-appservices/default.nix
+++ b/nixos/modules/services/misc/matrix-appservices/default.nix
@@ -20,7 +20,7 @@ let
 
       registrationContent = {
         id = name;
-        url =  "http://${host}:${toString port}";
+        url = "http://${host}:${toString port}";
         as_token = "$AS_TOKEN";
         hs_token = "$HS_TOKEN";
         sender_localpart = "$SENDER_LOCALPART";
@@ -151,10 +151,12 @@ in
       })
       cfg.services;
 
-    users.users = mapAttrs' (n: v: nameValuePair "matrix-as-${n}" {
-      group = "matrix-as-${n}";
-      isSystemUser = true;
-    }) cfg.services;
+    users.users = mapAttrs'
+      (n: v: nameValuePair "matrix-as-${n}" {
+        group = "matrix-as-${n}";
+        isSystemUser = true;
+      })
+      cfg.services;
     users.groups = mapAttrs' (n: v: nameValuePair "matrix-as-${n}" { }) cfg.services;
 
     # Create a service for each appservice
@@ -167,7 +169,7 @@ in
     services =
       let
         registrationFiles = mapAttrsToList (n: _: "/var/lib/matrix-as-${n}/${n}-registration.yaml")
-            (filterAttrs (_: v: v.registrationData != { }) cfg.services);
+          (filterAttrs (_: v: v.registrationData != { }) cfg.services);
       in
       mkIf cfg.addRegistrationFiles {
         matrix-synapse.app_service_config_files = mkIf (cfg.homeserver == "matrix-synapse") registrationFiles;
diff --git a/nixos/tests/matrix-appservices.nix b/nixos/tests/matrix-appservices.nix
new file mode 100644
index 000000000000..10bb45c4559a
--- /dev/null
+++ b/nixos/tests/matrix-appservices.nix
@@ -0,0 +1,121 @@
+import ./make-test-python.nix (
+  { pkgs, ... }:
+    let
+      homeserverURL = "http://homeserver:8008";
+      homeserverDomain = "example.com";
+
+      private_key = pkgs.runCommand "matrix_key.pem" {
+        buildInputs = [ pkgs.dendrite ];
+      } "generate-keys --private-key $out";
+    in
+      {
+        name = "dendrite";
+        meta = with pkgs.lib; {
+          maintainers = teams.matrix.members;
+        };
+
+        nodes = {
+          homeserver = { pkgs, ... }: {
+            services.dendrite = {
+              enable = true;
+              settings = {
+                global.server_name = homeserverDomain;
+                global.private_key = private_key;
+                client_api.registration_disabled = false;
+              };
+            };
+
+            networking.firewall.allowedTCPPorts = [ 8008 ];
+
+            services.matrix-appservices = {
+              inherit homeserverDomain homeserverURL;
+              addRegistrationFiles = true;
+              homeserver = "dendrite";
+              services = {
+                discord = {
+                  port = 29180;
+                  package = pkgs.mx-puppet-discord;
+                  format = "mx-puppet";
+                };
+              };
+            };
+          };
+
+          client = { pkgs, ... }: {
+            environment.systemPackages = [
+              (
+                pkgs.writers.writePython3Bin "do_test"
+                  { libraries = [ pkgs.python3Packages.matrix-nio ]; } ''
+                  import asyncio
+
+                  from nio import AsyncClient
+
+
+                  async def main() -> None:
+                      # Connect to dendrite
+                      client = AsyncClient("http://homeserver:8008", "alice")
+
+                      # Register as user alice
+                      response = await client.register("alice", "my-secret-password")
+
+                      # Log in as user alice
+                      response = await client.login("my-secret-password")
+
+                      # Create a new room
+                      response = await client.room_create(federate=False)
+                      room_id = response.room_id
+
+                      # Join the room
+                      response = await client.join(room_id)
+
+                      # Invite whatsapp user to room
+                      response = await client.room_invite(
+                        room_id,
+                        "@_discordpuppet_bot:${homeserverDomain}"
+                      )
+
+                      # Send a message to the room
+                      response = await client.room_send(
+                          room_id=room_id,
+                          message_type="m.room.message",
+                          content={
+                              "msgtype": "m.text",
+                              "body": "ping"
+                          }
+                      )
+
+                      # Sync responses
+                      response = await client.sync(timeout=30000)
+
+                      response = await client.joined_members(room_id)
+
+                      # Check the message was received by dendrite
+                      # last_message = response.rooms.join[room_id].timeline.events[-1].body
+
+                      # Leave the room
+                      response = await client.room_leave(room_id)
+
+                      # Close the client
+                      await client.close()
+
+                  asyncio.get_event_loop().run_until_complete(main())
+                ''
+              )
+            ];
+          };
+        };
+
+        testScript = ''
+          start_all()
+
+          with subtest("start the homeserver"):
+              homeserver.wait_for_unit("dendrite.service")
+              homeserver.wait_for_open_port(8008)
+              homeserver.wait_for_unit("matrix-as-discord.service")
+
+          with subtest("ensure messages can be exchanged"):
+              client.succeed("do_test")
+        '';
+
+      }
+)
