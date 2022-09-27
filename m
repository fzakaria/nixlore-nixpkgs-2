From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expand nats test
Date: Tue, 27 Sep 2022 17:15:07 +0000
Message-ID: <193211.patch.d27da0f1c78d@nixpkgs.nixlore.dev>
In-Reply-To: <193211@nixpkgs.nixlore.dev>
References: <193211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193211/commits/d27da0f1c78d1dd1be3760b0e3bba6960489ea56
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nats.nix |   2 +-
 nixos/tests/nats.nix                       | 124 +++++++++++++--------
 2 files changed, 77 insertions(+), 49 deletions(-)

diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
index 16d7eda0f71c..c65971c6a83c 100644
--- a/nixos/modules/services/networking/nats.nix
+++ b/nixos/modules/services/networking/nats.nix
@@ -138,7 +138,7 @@ in {
           RestrictNamespaces = true;
           RestrictRealtime = true;
           RestrictSUIDSGID = true;
-          SystemCallFilter = [ "@system-service" "~@privileged" ];
+          SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
           UMask = "0077";
         }
       ];
diff --git a/nixos/tests/nats.nix b/nixos/tests/nats.nix
index c650904e53bf..9f326bec2822 100644
--- a/nixos/tests/nats.nix
+++ b/nixos/tests/nats.nix
@@ -3,61 +3,89 @@ let
   port = 4222;
   username = "client";
   password = "password";
-  topic = "foo.bar";
 
-in import ./make-test-python.nix ({ pkgs, lib, ... }: {
+in
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
   name = "nats";
   meta = with pkgs.lib; { maintainers = with maintainers; [ c0deaddict ]; };
 
-  nodes = let
-    client = { pkgs, ... }: {
-      environment.systemPackages = with pkgs; [ natscli ];
-    };
-  in {
-    server = { pkgs, ... }: {
-      networking.firewall.allowedTCPPorts = [ port ];
-      services.nats = {
-        inherit port;
-        enable = true;
-        settings = {
-          authorization = {
-            users = [{
-              user = username;
-              inherit password;
-            }];
+  nodes =
+    let
+      client = { pkgs, ... }: {
+        environment.systemPackages = with pkgs; [ natscli ];
+      };
+    in
+    {
+      server = { pkgs, ... }: {
+        networking.firewall.allowedTCPPorts = [ port ];
+        services.nats = {
+          inherit port;
+          enable = true;
+          jetstream = true;
+          settings = {
+            jetstream = {
+              max_file = "32M";
+              max_mem = "32M";
+            };
+            authorization = {
+              users = [{
+                user = username;
+                inherit password;
+              }];
+            };
           };
         };
       };
+
+      client1 = client;
+      client2 = client;
     };
 
-    client1 = client;
-    client2 = client;
-  };
-
-  testScript = let file = "/tmp/msg";
-  in ''
-    def nats_cmd(*args):
-        return (
-            "nats "
-            "--server=nats://server:${toString port} "
-            "--user=${username} "
-            "--password=${password} "
-            "{}"
-        ).format(" ".join(args))
-
-    def parallel(*fns):
-        from threading import Thread
-        threads = [ Thread(target=fn) for fn in fns ]
-        for t in threads: t.start()
-        for t in threads: t.join()
-
-    start_all()
-    server.wait_for_unit("nats.service")
-
-    with subtest("pub sub"):
-        parallel(
-            lambda: client1.succeed(nats_cmd("sub", "--count", "1", "${topic}")),
-            lambda: client2.succeed("sleep 2 && {}".format(nats_cmd("pub", "${topic}", "hello"))),
-        )
-  '';
+  testScript =
+    let
+      stream = pkgs.writeText "stream.json" (builtins.toJSON {
+        name = "TEST";
+        subjects = [ "TEST.>" ];
+        retention = "limits";
+        storage = "file";
+        num_replicas = 1;
+      });
+      consumer = pkgs.writeText "consumer.json" (builtins.toJSON {
+        deliver_policy = "all";
+        deliver_subject = "consume";
+        filter_subject = "TEST.topic";
+      });
+    in
+    ''
+      def nats_cmd(*args):
+          return (
+              "nats "
+              "--server=nats://server:${toString port} "
+              "--user=${username} "
+              "--password=${password} "
+              "{}"
+          ).format(" ".join(args))
+
+      def parallel(*fns):
+          from threading import Thread
+          threads = [ Thread(target=fn) for fn in fns ]
+          for t in threads: t.start()
+          for t in threads: t.join()
+
+      start_all()
+      server.wait_for_unit("nats.service")
+
+      with subtest("pub sub"):
+          parallel(
+              lambda: client1.succeed(nats_cmd("sub", "--count", "1", "foo.bar")),
+              lambda: client2.succeed("sleep 2 && {}".format(nats_cmd("pub", "foo.bar", "hello"))),
+          )
+
+      with subtest("jetstream publish and consume"):
+          client1.succeed(nats_cmd("str", "add", "TEST", "--config", "${stream}"))
+          client1.succeed(nats_cmd("con", "add", "TEST", "CON", "--config", "${consumer}"))
+          client1.succeed(nats_cmd("pub", "TEST.topic", "hello"))
+          print(client1.succeed(nats_cmd("str", "info", "TEST")))
+          client2.succeed(nats_cmd("sub", "--count", "1", "--ack", "consume"))
+    '';
 })
