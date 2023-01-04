From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: throw from ghcjs.cc.outputs rather than ghcjs.cc
Date: Wed, 04 Jan 2023 09:03:43 +0000
Message-ID: <208993.patch.a3a2a12fa138@nixpkgs.nixlore.dev>
In-Reply-To: <208993@nixpkgs.nixlore.dev>
References: <208993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208993/commits/a3a2a12fa1387890560f43f07190ae0a7d201761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.ghcjs.stdenv.cc` currently `throw`s, and it is (a good)
part of the Nix semantics that exceptions transmit no information to
an enclosing `tryEval`.  This makes it impossible to express the
fact that the answer to "is the C compiler from GNU?" should be
`false` when no compiler exists.

The reason why `pkgsCross.ghcjs.stdenv.cc` is a `throw` is explained
here:

  https://github.com/NixOS/nixpkgs/blob/aa371581dd110352b217e214867dd2a83660fa3c/pkgs/stdenv/cross/default.nix#L67

which refers to this check in `splice.nix`:

  https://github.com/NixOS/nixpkgs/blob/aa371581dd110352b217e214867dd2a83660fa3c/pkgs/top-level/splice.nix#L59

Since the result of that check is always passed to `getOutputs`,
which is strict in its argument's `outputs` attribtue, we can simply
move the `throw` deeper into the `stdenv.cc` attrset.  This leaves
room to provide a useful value for attributes like `isGNU` and
`isClang` when the compiler is "none".

Hopefully this removes the need for the change in
b6ac11d8a69ad2a04bbbdbaa287da8ba5f7596d8 from #208947.
---
 pkgs/stdenv/cross/default.nix | 16 +++++++++++-----
 pkgs/top-level/splice.nix     |  4 ++--
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index bf410ec0a684..23aae1756b51 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -64,11 +64,17 @@ in lib.init bootStages ++ [
            else if crossSystem.useAndroidPrebuilt or false
              then buildPackages."androidndkPkgs_${crossSystem.ndkVer}".clang
            else if targetPlatform.isGhcjs
-             # Need to use `throw` so tryEval for splicing works, ugh.  Using
-             # `null` or skipping the attribute would cause an eval failure
-             # `tryEval` wouldn't catch, wrecking accessing previous stages
-             # when there is a C compiler and everything should be fine.
-             then throw "no C compiler provided for this platform"
+             then {
+               # Need to use `throw` for the `outputs` attribute so tryEval for
+               # splicing works.  Using `null` or skipping the attribute would
+               # cause an eval failure that `tryEval` wouldn't catch, wrecking
+               # accessing previous stages when there is a C compiler and
+               # everything should be fine.
+               outputs = throw "no C compiler provided for this platform";
+               libc = "none";
+               isClang = false;
+               isGNU = false;
+             }
            else if crossSystem.isDarwin
              then buildPackages.llvmPackages.libcxxClang
            else if crossSystem.useLLVM or false
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index ce536aa1fd2f..11a5bd9c6712 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -64,9 +64,9 @@ let
             # on {}
             tryGetOutputs = value0:
               let
-                inherit (builtins.tryEval value0) success value;
+                inherit (builtins.tryEval (getOutputs value0)) success value;
               in
-              getOutputs (lib.optionalAttrs success value);
+                lib.optionalAttrs success value;
             getOutputs = value: lib.genAttrs
               (value.outputs or (lib.optional (value ? out) "out"))
               (output: value.${output});
