From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] guile_3_0: patch the guild, guile-config and guile-snarf shebangs
Date: Sun, 13 Dec 2026 20:29:20 +0000
Message-ID: <602004.patch.2a393e89849a@nixpkgs.nixlore.dev>
In-Reply-To: <602004@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004/commits/2a393e89849acdf31854adca97bca2961920819d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/3.0.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
index b7eebf00f6c9..fce160be3095 100644
--- a/pkgs/development/interpreters/guile/3.0.nix
+++ b/pkgs/development/interpreters/guile/3.0.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  bashNonInteractive,
   boehmgc,
   buildPackages,
   gawk,
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) autoreconfHook;
 
   buildInputs = [
+    bashNonInteractive # Shebang of bin/guild
     libffi
     libtool
     libunistring
@@ -127,6 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
+
+    # guile-config and guile-snarf run on the build platform
+    patchShebangs --build $out/bin/guile-config $out/bin/.guile-snarf-wrapped
   ''
   # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
   # why `--with-libunistring-prefix' and similar options coming from
