From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: fix cross
Date: Mon, 31 Jul 2023 13:57:54 +0000
Message-ID: <246360.patch.df9449a03cad@nixpkgs.nixlore.dev>
In-Reply-To: <246360@nixpkgs.nixlore.dev>
References: <246360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246360/commits/df9449a03cad391869b6d8fabe3a6315caf074e3
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/p11-kit/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index 7f545958e71b..60e2ea76f1d5 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , docbook-xsl-nons
 , gtk-doc
@@ -25,6 +26,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-paLiRYgYshuedgDgW2nEsv4/Loq6qFyQMjfBJwqtHzw=";
   };
 
+  patches = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    # backport fix for "cannot run test program while cross compiling"
+    # remove on next release
+    (fetchpatch {
+      url = "https://github.com/p11-glue/p11-kit/pull/529.diff";
+      hash = "sha256-b+Zfq5/iFAYKTqTfJ0brPsKQy0bUcRq7X+fZNsxFMLI=";
+    })
+  ];
+
   outputs = [ "out" "bin" "dev"];
 
   # For cross platform builds of p11-kit, libtasn1 in nativeBuildInputs
