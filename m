From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] dockerTools: Update etc example
Date: Fri, 03 Dec 2021 16:06:53 +0000
Message-ID: <148456.patch.eb3fc9a07da1@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/eb3fc9a07da1eec35c6974a66eded9623136e6a7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-tools.nix           |  5 ++--
 pkgs/build-support/docker/examples.nix | 37 +++++++++++++++++---------
 2 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 3965817505c1..e793c2b9a562 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -415,8 +415,9 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     with subtest("etc"):
         docker.succeed("${examples.etc} | docker load")
-        docker.succeed("docker run --rm etc | grep localhost")
-        docker.succeed("docker image rm etc:latest")
+        docker.succeed("docker run --rm etc-img | grep -i hello")
+        docker.succeed("docker run --rm etc-img cat /etc/foo | grep 'foo: bar'")
+        docker.succeed("docker image rm etc-img:latest")
 
   '';
 })
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 9705cf865bfd..6c7926c3bc0b 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -563,28 +563,41 @@ rec {
     let
       inherit (pkgs) lib;
       nixosCore = (lib.nixos.core ({ config, modules, ... }: {
-        imports = [ pkgs.nixosModule modules.etc ];
-        environment.etc."hosts" = {
+        imports = [
+          pkgs.nixosModule
+          modules.etcActivation
+          modules.users
+        ];
+        environment.etc."foo" = {
           text = ''
-            127.0.0.1 localhost
-            ::1 localhost
+            foo: bar
           '';
           mode = "0456";
         };
+        environment.systemPackages = [
+          pkgs.hello
+          pkgs.coreutils
+        ];
+        users.users.foo = { isSystemUser = true; group = "foo"; };
+        users.groups.foo = {};
+        users.users.nobody.shell = "/run/current-system/sw/bin/false";
+        users.users.root.shell = "/run/current-system/sw/bin/false";
+        users.users.foo.shell = "/run/current-system/sw/bin/false";
+        users.defaultUserShell = "/run/current-system/sw/bin/false";
       }));
     in pkgs.dockerTools.streamLayeredImage {
-      name = "etc";
+      name = "etc-img";
       tag = "latest";
       enableFakechroot = true;
       fakeRootCommands = ''
-        mkdir -p /etc
-        ${nixosCore.config.system.build.etcActivationCommands}
+        mkdir -p /etc /run /nix/var/nix/gcroots
+        ${nixosCore.config.system.activation.externalActivationScript}
+        chmod -R a-w /
       '';
-      config.Cmd = pkgs.writeScript "etc-cmd" ''
-        #!${pkgs.busybox}/bin/sh
-        ${pkgs.busybox}/bin/cat /etc/hosts
-      '';
-    };
+      config.Cmd = [ "hello" ];
+      config.Env = [ "PATH=/run/current-system/sw/bin" ];
+      config.User = "foo";
+    } // { nixos = nixosCore; };
 
   # Example export of the bash image
   exportBash = pkgs.dockerTools.exportImage { fromImage = bash; };
