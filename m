From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dar: use fetchzip
Date: Tue, 22 Nov 2022 06:12:59 +0000
Message-ID: <202310.patch.6061e43de34e@nixpkgs.nixlore.dev>
In-Reply-To: <202310@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310/commits/6061e43de34ee4a1f4f5e431a4cbf8190f095dd0
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's cleaner to have the source files directly rather than the tarball. fetchzip
unpacks tarballs after fetching them.
---
 pkgs/tools/backup/dar/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
index a364c4f13942..c697bb4f20f7 100644
--- a/pkgs/tools/backup/dar/default.nix
+++ b/pkgs/tools/backup/dar/default.nix
@@ -2,7 +2,7 @@ args @ {
   lib,
   stdenv,
   llvmPackages_12, # Anything newer than 11
-  fetchurl,
+  fetchzip,
   which,
   attr,
   e2fsprogs,
@@ -31,9 +31,9 @@ stdenv.mkDerivation rec {
   version = "2.7.7";
   pname = "dar";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "mirror://sourceforge/dar/${pname}-${version}.tar.gz";
-    sha256 = "sha256-wD4vUu/WWi8Ee2C77aJGDLUlFl4b4y8RC2Dgzs4/LMk=";
+    sha256 = "sha256-643hU28Vl0QaqdKoKdQ1Z/j5drE59/jw5xkVO/g+MSw=";
   };
 
   outputs = [ "out" "dev" ];
