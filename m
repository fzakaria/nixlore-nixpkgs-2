From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support: order comments above corresponding line
Date: Mon, 19 Dec 2022 07:48:23 +0000
Message-ID: <206815.patch.b33ee831d303@nixpkgs.nixlore.dev>
In-Reply-To: <206815@nixpkgs.nixlore.dev>
References: <206815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206815/commits/b33ee831d3032014d2277a4902e41d67fe599fa3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f174424e265d..80c3214f06a3 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -66,14 +66,15 @@ rec {
       # prevent infinite recursion for the default stdenv value
       defaultStdenv = stdenv;
     in
-    { stdenv ? defaultStdenv
+    {
     # which stdenv to use, defaults to a stdenv with a C compiler, pkgs.stdenv
-    , runLocal ? false
+      stdenv ? defaultStdenv
     # whether to build this derivation locally instead of substituting
-    , derivationArgs ? {}
+    , runLocal ? false
     # extra arguments to pass to stdenv.mkDerivation
-    , name
+    , derivationArgs ? {}
     # name of the resulting derivation
+    , name
     # TODO(@Artturin): enable strictDeps always
     }: buildCommand:
     stdenv.mkDerivation ({
