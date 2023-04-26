From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio: remove musl patch
Date: Wed, 26 Apr 2023 20:49:24 +0000
Message-ID: <228392.patch.7905d9ea6b02@nixpkgs.nixlore.dev>
In-Reply-To: <228392@nixpkgs.nixlore.dev>
References: <228392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228392/commits/7905d9ea6b0290ea6a3f548f3aad71835f01cbdf
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch that was applied for glibc-2.36 tackles the same issue
---
 pkgs/development/libraries/libcdio/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
index c2bdea588dc0..2124e696d343 100644
--- a/pkgs/development/libraries/libcdio/default.nix
+++ b/pkgs/development/libraries/libcdio/default.nix
@@ -23,13 +23,6 @@ stdenv.mkDerivation rec {
       url = "https://savannah.gnu.org/patch/download.php?file_id=52179";
       sha256 = "1v15gxhpi4bgcr12pb3d9c3hiwj0drvc832vic7sham34lhjmcbb";
     })
-  ] ++ lib.optionals stdenv.hostPlatform.isMusl [
-    (fetchpatch {
-      name = "musl-realpath-test.patch";
-      url = "https://git.alpinelinux.org/aports/plain/community/libcdio/disable-broken-test.patch?id=058a8695c12ae13b40c981ee98809352490b6155";
-      includes = [ "test/driver/realpath.c" ];
-      sha256 = "sha256-6j2bjMed2l+TFZ5emjCcozzF/kkGA8FVifJB8U7QceU=";
-    })
   ];
 
   postPatch = ''
