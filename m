From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: 1.4.8 -> 1.4.9
Date: Wed, 24 Mar 2021 17:17:12 +0000
Message-ID: <117491.patch.d4fda42a845b@nixpkgs.nixlore.dev>
In-Reply-To: <117491@nixpkgs.nixlore.dev>
References: <117491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117491/commits/d4fda42a845bcda970646afae66f4425b8cd6be7
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix        |  8 ++------
 .../compression/zstd/playtests-darwin.patch    | 18 ------------------
 2 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/tools/compression/zstd/playtests-darwin.patch

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 2da5a725e71c..4c4df6bd4c58 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -7,23 +7,19 @@
 
 stdenv.mkDerivation rec {
   pname = "zstd";
-  version = "1.4.8";
+  version = "1.4.9";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "zstd";
     rev = "v${version}";
-    sha256 = "018zgigp5xlrb4mgshgrvns0cfbhhcg89cifbjj4rv6s3n9riphw";
+    sha256 = "ZIzT951WTC3W9BJ0r793BYdJsEAql6yr5vqRUr3tVKE=";
   };
 
   nativeBuildInputs = [ cmake ]
    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
   buildInputs = lib.optional stdenv.hostPlatform.isUnix bash;
 
-  patches = [
-    ./playtests-darwin.patch
-  ];
-
   postPatch = lib.optionalString (!static) ''
     substituteInPlace build/cmake/CMakeLists.txt \
       --replace 'message(SEND_ERROR "You need to build static library to build tests")' ""
diff --git a/pkgs/tools/compression/zstd/playtests-darwin.patch b/pkgs/tools/compression/zstd/playtests-darwin.patch
deleted file mode 100644
index a98365eec33a..000000000000
--- a/pkgs/tools/compression/zstd/playtests-darwin.patch
+++ /dev/null
@@ -1,18 +0,0 @@
---- a/tests/playTests.sh
-+++ b/tests/playTests.sh
-@@ -109,5 +109,2 @@ esac
- case "$UNAME" in
--  Darwin) MD5SUM="md5 -r" ;;
--  FreeBSD) MD5SUM="gmd5sum" ;;
--  OpenBSD) MD5SUM="md5" ;;
-   *) MD5SUM="md5sum" ;;
-@@ -116,5 +113,2 @@ esac
- MTIME="stat -c %Y"
--case "$UNAME" in
--    Darwin | FreeBSD | OpenBSD) MTIME="stat -f %m" ;;
--esac
- 
-@@ -752,3 +746,2 @@ zstd -d --rm dirTestDict/*.zst -D tmpDictC  # note : use internal checksum by de
- case "$UNAME" in
--  Darwin) println "md5sum -c not supported on OS-X : test skipped" ;;  # not compatible with OS-X's md5
-   *) $MD5SUM -c tmph1 ;;
