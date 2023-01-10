From: "Damjan Georgievski" <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/80] systemd: 251.7 -> 251.10
Date: Tue, 10 Jan 2023 16:45:38 +0000
Message-ID: <210066.patch.4626fe0c3e43@nixpkgs.nixlore.dev>
In-Reply-To: <210066@nixpkgs.nixlore.dev>
References: <210066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210066/commits/4626fe0c3e43a52637238ef400ac964c755d8c06
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/systemd/systemd-stable/compare/v251.7...v251.10
Commits: 171, Files changed: 156

also fixes an security issue with systemd-coredump:
https://www.openwall.com/lists/oss-security/2022/12/21/3
---
 pkgs/os-specific/linux/systemd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 47dbbb21db38..f3caf69cac1c 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -122,7 +122,7 @@ assert withHomed -> withCryptsetup;
 let
   wantCurl = withRemote || withImportd;
   wantGcrypt = withResolved || withImportd;
-  version = "251.7";
+  version = "251.10";
 
   # Bump this variable on every (major) version change. See below (in the meson options list) for why.
   # command:
@@ -139,7 +139,7 @@ stdenv.mkDerivation {
     owner = "systemd";
     repo = "systemd-stable";
     rev = "v${version}";
-    sha256 = "sha256-Sa5diyNFyYtREo1xSCcufAW83ZZGZvueoDVuQ2r8wno=";
+    sha256 = "sha256-l54aGI1KUjntrse5+HYyCHa/7i1EmbZPkQaxN0IB9kU=";
   };
 
   # On major changes, or when otherwise required, you *must* reformat the patches,
