From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mc: update postPatch phase
Date: Sun, 05 Feb 2023 08:52:29 +0000
Message-ID: <214705.patch.0556ca0f88a3@nixpkgs.nixlore.dev>
In-Reply-To: <214705@nixpkgs.nixlore.dev>
References: <214705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214705/commits/0556ca0f88a30006a3833c3c675db4677c978d5b
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/mc/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
index a03a1addb437..d45e6a699aeb 100644
--- a/pkgs/applications/file-managers/mc/default.nix
+++ b/pkgs/applications/file-managers/mc/default.nix
@@ -66,9 +66,6 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace src/filemanager/ext.c \
       --replace /bin/rm ${coreutils}/bin/rm
-
-    substituteInPlace misc/ext.d/misc.sh.in \
-      --replace /bin/cat ${coreutils}/bin/cat
   '';
 
   postFixup = lib.optionalString ((!stdenv.isDarwin) && x11Support) ''
