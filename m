From: "Christian Burger" <christian@krikkel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security: enable pam_mount when cryptHomeLuks is set
Date: Tue, 21 Jun 2022 11:55:18 +0000
Message-ID: <178431.patch.8c283d456e14@nixpkgs.nixlore.dev>
In-Reply-To: <178431@nixpkgs.nixlore.dev>
References: <178431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178431/commits/8c283d456e1468dc1dca1042e59263eb083a667e
X-GitHub-Login: christian-burger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatically enable `pam_mount`, when `cryptHomeLuks` is set for a
user.

Rational: When `users.users.<username>.cryptHomeLuks` is set on its own
without setting `security.pam.mount.enable` to `true`, the given LUKS
device is not mounted on login. But the brief description of the option
`cryptHomeLuks` suggests to the user, its going to be mounted and
mentions nothing of further configuration steps to be taken.
---
 nixos/modules/security/pam_mount.nix         |  3 ++-
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/crypthomeluks.nix                | 26 ++++++++++++++++++++
 pkgs/os-specific/linux/pam_mount/default.nix |  6 ++++-
 4 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/crypthomeluks.nix

diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
index 1d0efee8ca8e..57dd0f397925 100644
--- a/nixos/modules/security/pam_mount.nix
+++ b/nixos/modules/security/pam_mount.nix
@@ -14,6 +14,7 @@ let
   '';
 
   anyPamMount = any (attrByPath ["pamMount"] false) (attrValues config.security.pam.services);
+  anyHomeLuks = any (user: ! isNull user.cryptHomeLuks) (attrValues config.users.users);
 in
 
 {
@@ -128,7 +129,7 @@ in
 
   };
 
-  config = mkIf (cfg.enable || anyPamMount) {
+  config = mkIf (cfg.enable || anyPamMount || anyHomeLuks) {
 
     environment.systemPackages = [ pkgs.pam_mount ];
     environment.etc."security/pam_mount.conf.xml" = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3253a3c750be..500249561d42 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -110,6 +110,7 @@ in {
   cri-o = handleTestOn ["x86_64-linux"] ./cri-o.nix {};
   custom-ca = handleTest ./custom-ca.nix {};
   croc = handleTest ./croc.nix {};
+  crypthomeluks = handleTest ./crypthomeluks.nix {};
   deluge = handleTest ./deluge.nix {};
   dendrite = handleTest ./matrix/dendrite.nix {};
   dex-oidc = handleTest ./dex-oidc.nix {};
diff --git a/nixos/tests/crypthomeluks.nix b/nixos/tests/crypthomeluks.nix
new file mode 100644
index 000000000000..1a9fbdc76904
--- /dev/null
+++ b/nixos/tests/crypthomeluks.nix
@@ -0,0 +1,26 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+let
+  cryptHomeLuksPath = "/dev/mapper/alice-home-encrypted";
+  pamMountConfPath = "/etc/security/pam_mount.conf.xml";
+in
+{
+  name = "crypthomeluks";
+  nodes = {
+    machineWithCryptHomeLuks = { ... }:
+    {
+      users.users.alice = { isNormalUser = true; cryptHomeLuks = cryptHomeLuksPath; };
+    };
+    machineWithoutCryptHomeLuks = { ... }:
+    {
+      users.users.alice = { isNormalUser = true; };
+    };
+  };
+
+  testScript = ''
+      machineWithCryptHomeLuks.wait_for_unit("default.target")
+      machineWithCryptHomeLuks.succeed("grep '<volume [^>]*path=\"${cryptHomeLuksPath}\"' ${pamMountConfPath}")
+      machineWithoutCryptHomeLuks.wait_for_unit("default.target")
+      machineWithoutCryptHomeLuks.fail("test -f ${pamMountConfPath}")
+  '';
+})
diff --git a/pkgs/os-specific/linux/pam_mount/default.nix b/pkgs/os-specific/linux/pam_mount/default.nix
index 12209d1b88f0..a70fab5b8946 100644
--- a/pkgs/os-specific/linux/pam_mount/default.nix
+++ b/pkgs/os-specific/linux/pam_mount/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libtool, pam, libHX, libxml2, pcre, perl, openssl, cryptsetup, util-linux }:
+{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, libtool, pam, libHX, libxml2, pcre, perl, openssl, cryptsetup, util-linux, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "pam_mount";
@@ -43,4 +43,8 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
+
+  passthru.tests = {
+    cryptHomeLuks = nixosTests.crypthomeluks;
+  };
 }
