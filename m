From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: 2.12.0 -> 2.12.1
Date: Mon, 27 Feb 2023 23:11:05 +0000
Message-ID: <218701.patch.36fccf2fdb24@nixpkgs.nixlore.dev>
In-Reply-To: <218701@nixpkgs.nixlore.dev>
References: <218701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218701/commits/36fccf2fdb240c8fe71c7ec0752572e227c85140
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 9958201c071a..b187a1d64245 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -49,31 +49,24 @@ in
 
 stdenv.mkDerivation rec {
   pname = "mir";
-  version = "2.12.0";
+  version = "2.12.1";
 
   src = fetchFromGitHub {
     owner = "MirServer";
     repo = "mir";
     rev = "v${version}";
-    hash = "sha256-HQmcYnmzeJCsgMoM/y70PCF+3umZh0xJS5S0wFODlmo=";
+    hash = "sha256-c9lFlzoxj45Xx5FYd0O/arVCV9ilArzj5GrPuJigJ4E=";
   };
 
   patches = [
     # Fixes various path concatenation problems and missing GNUInstallDirs variable uses that affect
     # install locations and generated pkg-config files
-    # Remove when a version > 2.12.0 has the fixes
+    # Remove when a version > 2.12.1 has the fixes
     (fetchpatch {
       name = "0001-mir-Better-install-path-concatenations-and-more-GNUInstallDirs-variables.patch";
       url = "https://github.com/MirServer/mir/commit/58c4ca628748278b1eb7a3721ad9a0c3590e28f2.patch";
       hash = "sha256-+FNVlApaVzA94cy4awulLwTtggD07xACbvjII/RxyRM=";
     })
-    # Fixes doc building
-    # Remove when a version > 2.12.0 has the fix
-    (fetchpatch {
-      name = "0002-mir-better-removal-of-existing-docs.patch";
-      url = "https://github.com/MirServer/mir/commit/04892531c988201f0219ce140f27d7ff60eeebd5.patch";
-      hash = "sha256-LyGgaIoe6mk4IQxBo6Xk5SmIBtTXOXAOA1xAgsdhcLY=";
-    })
   ];
 
   postPatch = ''
