From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] pdepend: remove prefix from `sha256`
Date: Wed, 21 Dec 2022 11:23:47 +0000
Message-ID: <207092.patch.27c5e9751245@nixpkgs.nixlore.dev>
In-Reply-To: <207092@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092/commits/27c5e9751245d0cce6a10a7d1ba227fa9d5fcccd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdepend/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/pdepend/default.nix b/pkgs/development/php-packages/pdepend/default.nix
index e94d925e2843..e7e288b80706 100644
--- a/pkgs/development/php-packages/pdepend/default.nix
+++ b/pkgs/development/php-packages/pdepend/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/pdepend/pdepend/releases/download/${version}/pdepend.phar";
-    sha256 = "sha256-/fmrmtMBFycN6su/JEdFzB2uTDtHZvhZMYgl7duaaIE=";
+    sha256 = "/fmrmtMBFycN6su/JEdFzB2uTDtHZvhZMYgl7duaaIE=";
   };
 
   dontUnpack = true;
@@ -37,5 +37,6 @@ stdenv.mkDerivation {
     ";
     maintainers = teams.php.members;
     platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
