From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/fakeroute: init
Date: Tue, 20 Jun 2023 23:07:31 +0000
Message-ID: <238843.patch.4bbecb600a1c@nixpkgs.nixlore.dev>
In-Reply-To: <238843@nixpkgs.nixlore.dev>
References: <238843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238843/commits/4bbecb600a1c753bd04c63a6d3a237b8f9fc1949
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1761cbc88b503427486c8cd128f8c37adf753353)
---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/fakeroute.nix                   | 22 +++++++++++++++++++++
 pkgs/tools/networking/fakeroute/default.nix |  4 +++-
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/fakeroute.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1eae0038ce80..85daf4e6e48b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -251,6 +251,7 @@ in {
   etebase-server = handleTest ./etebase-server.nix {};
   etesync-dav = handleTest ./etesync-dav.nix {};
   evcc = handleTest ./evcc.nix {};
+  fakeroute = handleTest ./fakeroute.nix {};
   fancontrol = handleTest ./fancontrol.nix {};
   fcitx5 = handleTest ./fcitx5 {};
   fenics = handleTest ./fenics.nix {};
diff --git a/nixos/tests/fakeroute.nix b/nixos/tests/fakeroute.nix
new file mode 100644
index 000000000000..37b174524ab8
--- /dev/null
+++ b/nixos/tests/fakeroute.nix
@@ -0,0 +1,22 @@
+import ./make-test-python.nix ({ lib, pkgs, ...} : {
+  name = "fakeroute";
+  meta.maintainers = with lib.maintainers; [ rnhmjoj ];
+
+  nodes.machine = { ... }: {
+    imports = [ ../modules/profiles/minimal.nix ];
+    services.fakeroute.enable = true;
+    services.fakeroute.route =
+      [ "216.102.187.130" "4.0.1.122"
+        "198.116.142.34" "63.199.8.242"
+      ];
+    environment.systemPackages = [ pkgs.traceroute ];
+  };
+
+  testScript =
+    ''
+      start_all()
+      machine.wait_for_unit("fakeroute.service")
+      machine.succeed("traceroute 127.0.0.1 | grep -q 216.102.187.130")
+    '';
+})
+
diff --git a/pkgs/tools/networking/fakeroute/default.nix b/pkgs/tools/networking/fakeroute/default.nix
index 80753112a31e..fc07b1d9f66c 100644
--- a/pkgs/tools/networking/fakeroute/default.nix
+++ b/pkgs/tools/networking/fakeroute/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "fakeroute";
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-DoXGJm8vOlAD6ZuvVAt6bkgfahc8WgyYIXCrgqzfiWg=";
   };
 
+  passthru.tests.fakeroute = nixosTests.fakeroute;
+
   meta = with lib; {
     description = ''
       Make your machine appears to be anywhere on the internet in a traceroute
