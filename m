From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 15 Jul 2021 18:21:50 +0000
Message-ID: <130297.patch.0a29fb320445@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297/commits/0a29fb32044555f0da0ad65f4c7a58237c021051
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a safer default configuration, changing:

* the plausible HTTP web server
* the Erlang Beam VM inter-node RPC port
* the Erlang EPMD port

to be listening on localhost only.

This makes Plausible have a safe default configuration, like all other
networked services in NixOS

For background discussion, see: https://github.com/NixOS/nixpkgs/issues/130244
---
 nixos/modules/services/web-apps/plausible.nix | 77 +++++++++++++++++++
 pkgs/servers/web-apps/plausible/default.nix   |  8 ++
 2 files changed, 85 insertions(+)

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
index b56848b79d21..cf8fdb82d91d 100644
--- a/nixos/modules/services/web-apps/plausible.nix
+++ b/nixos/modules/services/web-apps/plausible.nix
@@ -96,6 +96,17 @@ in {
           framework docs</link>.
         '';
       };
+      listenAddress = mkOption {
+        default = "127.0.0.1";
+        type = types.str;
+        description = ''
+          The IP address on which the server is listening.
+
+          When changing listen IPs, also consider
+          <xref linkend="opt-services.plausible.erlang.vmListenAddress" /> and
+          <xref linkend="opt-services.plausible.erlang.epmdListenAddress" />.
+        '';
+      };
       port = mkOption {
         default = 8000;
         type = types.port;
@@ -116,6 +127,34 @@ in {
       };
     };
 
+    erlang = {
+      vmListenAddress = mkOption {
+        default = "127.0.0.1";
+        type = types.str;
+        description = ''
+          The IP address on which Beam (Erlang VM) is listening for
+          inter-node communication. See
+          <link xlink:href="https://erlang.org/doc/man/kernel_app.html#configuration">
+            <literal>inet_dist_use_interface</literal>
+          </link>.
+
+          The value given here is a normal IP address; it is translated
+          to an Erlang IP address tuple by this module.
+        '';
+      };
+      epmdListenAddress = mkOption {
+        default = "127.0.0.1";
+        type = types.str;
+        description = ''
+          The IP address on which the Erlang Port Mapper Daemon
+          spawned by Plausible is listening on. See
+          <link xlink:href="https://erlang.org/doc/man/epmd.html#environment-variables">
+            <literal>ERL_EPMD_ADDRESS</literal>
+          </link>.
+        '';
+      };
+    };
+
     mail = {
       email = mkOption {
         default = "hello@plausible.local";
@@ -205,6 +244,44 @@ in {
             # Configuration options from
             # https://plausible.io/docs/self-hosting-configuration
             PORT = toString cfg.server.port;
+            LISTEN_IP = cfg.server.listenAddress;
+            # Elixir spwans the Erlang VM, which will listen by default on all
+            # interfaces for messages between Erlang nodes (capable of)
+            # remote code execution; it can be protected by a cookie; see
+            # https://erlang.org/doc/reference_manual/distributed.html#security).
+            # To restrict this to an interface of our choice (e.g. localhost
+            # or a VPN IP) we need to set `inet_dist_use_interface`,
+            # which accepts the IP address as an Erlang tuple.
+            RELEASE_VM_ARGS =
+              let
+                ip = cfg.erlang.vmListenAddress;
+                # Elixir script that turns an IP address into an Erlang address tuple,
+                # printing it to stdout, and failing on invalid parse.
+                # Also works on IPv6.
+                # Example: `127.0.0.1` -> `{127,0,0,1}`.
+                erlangAddressTupleCommand = pkgs.writeTextFile {
+                  executable = true;
+                  name = "ip-to-erlang-address-tuple.exs";
+                  text = ''
+                    #! ${pkgs.elixir}/bin/elixir
+                    case :inet.parse_address('${ip}') do
+                      {:ok, ip_addr} ->
+                        IO.write(inspect(ip_addr))
+
+                      {:error, reason} ->
+                        IO.puts(:stderr, "Invalid IP address '#{'${ip}'}'; error: #{inspect(reason)}")
+                        System.halt(1) # `halt()` terminates ~1 second faster than `stop()`
+                    end
+                  '';
+                };
+              in
+                pkgs.runCommand "plausible-vm-args" {} ''
+                  set -eu -o pipefail
+                  IP=$(${erlangAddressTupleCommand})
+                  echo "-kernel inet_dist_use_interface \"$IP\"" > "$out"
+                '';
+            # Elixir also spawns EPMD; set its listen address.
+            ERL_EPMD_ADDRESS = cfg.erlang.epmdListenAddress;
             DISABLE_REGISTRATION = boolToString cfg.server.disableRegistration;
 
             RELEASE_TMP = "/var/lib/plausible/tmp";
diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index 2cdd33a245e5..9cc922f687cb 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -69,6 +69,14 @@ beamPackages.mixRelease {
     # Ensure that `tzdata` doesn't write into its store-path
     # https://github.com/plausible/analytics/pull/1096, but rebased onto 1.3.0
     ./tzdata-rebased.patch
+
+    # Allow user to specify listen interface via LISTEN_IP.
+    # https://github.com/plausible/analytics/pull/1190, but rebased onto 1.3.0
+    (fetchpatch {
+      name = "plausible-Allow-user-to-specify-listen-interface-via-LISTEN_IP.patch";
+      url = "https://github.com/nh2/analytics/commit/63aa7f5206ba2459ff7d04a842fe3ed6663975bc.patch";
+      sha256 = "1lhlhipnsisb9cz5m28i120c0ffwcfjjrypvmjxivlh32lx8mhbx";
+    })
   ];
 
   passthru = {
