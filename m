From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] drbd-utils: fixes
Date: Mon, 19 Apr 2021 21:24:53 +0000
Message-ID: <119904.patch.aa885fc3277f@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904/commits/aa885fc3277f8b6151c0b40c02470d5af078a451
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/drbd.nix | 2 +-
 pkgs/os-specific/linux/drbd-utils/default.nix       | 6 ++----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/drbd.nix b/nixos/modules/services/network-filesystems/drbd.nix
index a95b255ea163..4b42baba3eb1 100644
--- a/nixos/modules/services/network-filesystems/drbd.nix
+++ b/nixos/modules/services/network-filesystems/drbd.nix
@@ -61,7 +61,7 @@ let cfg = config.services.drbd; in
       };
       preStart = ''
         # Check the configuration file for syntax errors
-        ${pkgs.drbd}/bin/drbdadm sh-nop
+        ${pkgs.drbd-utils}/bin/drbdadm sh-nop
       '';
       script = ''
         # Activate all resources on start
diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
index 7ce132b89a07..87925c69f9fc 100644
--- a/pkgs/os-specific/linux/drbd-utils/default.nix
+++ b/pkgs/os-specific/linux/drbd-utils/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchurl
 , flex
 , systemd
@@ -20,8 +21,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256:0s1dgg4nvvvxzh9qrah3n15b92h38b8m9pa43s14fdjdg11m6wk2";
   };
 
-  # patches = [ ./pass-force.patch ./fix-glibc-compilation.patch ];
-
   nativeBuildInputs = [
     flex
     libxslt
@@ -43,7 +42,6 @@ stdenv.mkDerivation rec {
   ];
 
   makeFlags = [
-    "SHELL=${stdenv.shell}"
     "OCF_ROOT=${resource-agents}/lib/ocf"
     "SOURCE_DATE_EPOCH=1"
     "WANT_DRBD_REPRODUCIBLE_BUILD=1"
