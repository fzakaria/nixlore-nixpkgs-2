From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] p11-kit: add bashNonInteractive for the trust-extract-compat shebang
Date: Sun, 13 Dec 2026 20:23:17 +0000
Message-ID: <602000.patch.04bdf955a73c@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/04bdf955a73cd2042d87126171afedfb692cf598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p1/p11-kit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index c9a954d7809a..14068303cde2 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   meson,
   ninja,
@@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the installed libexec/p11-kit/trust-extract-compat
     libffi
     libtasn1
     libintl
