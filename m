From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ssl-cert-check: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:59:56 +0000
Message-ID: <601510.patch.e62b548f23e5@nixpkgs.nixlore.dev>
In-Reply-To: <601510@nixpkgs.nixlore.dev>
References: <601510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601510/commits/e62b548f23e5e59dccd2dfcdc6053f917cf1a721
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssl-cert-check/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ss/ssl-cert-check/package.nix b/pkgs/by-name/ss/ssl-cert-check/package.nix
index 6d5d7116f602..afb328e53218 100644
--- a/pkgs/by-name/ss/ssl-cert-check/package.nix
+++ b/pkgs/by-name/ss/ssl-cert-check/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   coreutils,
   fetchFromGitHub,
   findutils,
@@ -24,11 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "07k2n4l68hykraxvy030djc208z8rqff3kc7wy4ib9g6qj7s4mif";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of ssl-cert-check
     coreutils
     findutils
     gawk
