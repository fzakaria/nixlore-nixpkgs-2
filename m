From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/79] sudo-nspawn: merge with `pkgs.sudo`
Date: Tue, 05 Oct 2021 19:47:10 +0000
Message-ID: <140669.patch.1fd3769c6cb2@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/1fd3769c6cb2fd66c0749eb40096e01eec93a4da
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The feature can now be activated via `withStaticSudoers`. Also, the
patches aren't needed anymore since these are part of the current
`sudo`-release that's also in `nixpkgs`.
---
 pkgs/tools/security/sudo/default.nix |  5 ++++-
 pkgs/tools/security/sudo/nspawn.nix  | 18 ------------------
 pkgs/top-level/all-packages.nix      |  2 +-
 3 files changed, 5 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/tools/security/sudo/nspawn.nix

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index 58afd5318df0..88fcf0a3af9c 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -10,6 +10,7 @@
 , sendmailPath ? "/run/wrappers/bin/sendmail"
 , withInsults ? false
 , withSssd ? false
+, withStaticSudoers ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +42,8 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional withSssd [
     "--with-sssd"
     "--with-sssd-lib=${sssd}/lib"
+  ] ++ lib.optionals withStaticSudoers [
+    "--enable-static-sudoers"
   ];
 
   configureFlagsArray = [
@@ -86,7 +89,7 @@ stdenv.mkDerivation rec {
 
     license = "https://www.sudo.ws/sudo/license.html";
 
-    maintainers = with lib.maintainers; [ eelco delroth ];
+    maintainers = with lib.maintainers; [ eelco delroth ma27 ];
 
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/tools/security/sudo/nspawn.nix b/pkgs/tools/security/sudo/nspawn.nix
deleted file mode 100644
index e0df86542aa4..000000000000
--- a/pkgs/tools/security/sudo/nspawn.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ sudo, fetchpatch, autoreconfHook, lib }:
-
-sudo.overrideAttrs ({ nativeBuildInputs ? [], configureFlags ? [], patches ? [], meta, ... }: {
-  patches = patches ++ [
-    (fetchpatch {
-      url = "https://github.com/sudo-project/sudo/commit/4b365300a70900f000886729431be93dbbc323b0.patch";
-      sha256 = "sha256-1CB2vBf5FIsDeTBllklcSdCHw59pKtixwGGALlsHScM=";
-    })
-  ];
-  nativeBuildInputs = nativeBuildInputs ++ [ autoreconfHook ];
-  configureFlags = configureFlags ++ [
-    "--enable-static-sudoers"
-  ];
-  meta = meta // {
-    maintainers = meta.maintainers ++ [ lib.maintainers.ma27 ];
-    description = "`sudo(8)`, but with `--enable-static-sudoers`";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1823fd3852f1..2c6cec419c74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9894,7 +9894,7 @@ with pkgs;
 
   sudo = callPackage ../tools/security/sudo { };
 
-  sudo-nspawn = callPackage ../tools/security/sudo/nspawn.nix { };
+  sudo-nspawn = sudo.override { withStaticSudoers = true; };
 
   suidChroot = callPackage ../tools/system/suid-chroot { };
 
