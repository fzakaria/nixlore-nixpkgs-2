From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Treewide: change all occurrences of "name" to "pname-version"
Date: Thu, 19 Nov 2020 21:42:19 +0000
Message-ID: <104045.c730654815@nixpkgs.nixlore.dev>
In-Reply-To: <104045@nixpkgs.nixlore.dev>
References: <104045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104045#issuecomment-730654815
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what is structuredAttrs?

https://github.com/NixOS/nixpkgs/pull/72074 && https://nixos.mayflower.consulting/blog/2020/01/20/structured-attrs/

> @doronbehar : then, in a certain sense, the expression itself becomes a "build input" of itself?

I'm not sure I understand your explanation, but to demonstrate how easily rebuilds can be triggered, consider a change such as:

```diff
diff --git i/pkgs/development/compilers/gcc/9/default.nix w/pkgs/development/compilers/gcc/9/default.nix
index 305ed56df78..e39c787284b 100644
--- i/pkgs/development/compilers/gcc/9/default.nix
+++ w/pkgs/development/compilers/gcc/9/default.nix
@@ -83,6 +83,7 @@ in
 stdenv.mkDerivation ({
   pname = "${crossNameAddon}${name}${if stripped then "" else "-debug"}";
   inherit version;
+  dummyVar = "bla";
 
   builder = ../builder.sh;
 
```

That would rebuild the world, and you can see that via running `nix show-derivation -f. gcc.cc` before and after the change, and inspect the diff in a text editor.

The difference between the derivations can be found in the `env` attribute of the derivations, where the `dummyVar` environment variable which you and I know that won't affect the build is the culprint, but Nix doesn't know it.

In general `nix show-derivation -f.` is the judge, though ofborg has a more sophisticated way of doing that in a batch.

What's so frustrating about it is that our `default-builder.sh` and most of it's derivatives handle the conditionals which ideally should have been evaluated by Nix. A real world examples of such unnecessary rebuilds triggered is (only the Darwin rebuilds of) e.g: https://github.com/NixOS/nixpkgs/issues/94952#issuecomment-673557750 .

Even changes in the **order** of inputs in a Nix arrays causes rebuilds, consider this change:

```diff
diff --git i/pkgs/development/compilers/gcc/9/default.nix w/pkgs/development/compilers/gcc/9/default.nix
index 305ed56df78..d73089e9c0c 100644
--- i/pkgs/development/compilers/gcc/9/default.nix
+++ w/pkgs/development/compilers/gcc/9/default.nix
@@ -168,7 +168,7 @@ stdenv.mkDerivation ({
     ++ optional targetPlatform.isLinux patchelf;
 
   buildInputs = [
-    gmp mpfr libmpc libelf
+    mpfr gmp libmpc libelf
     targetPackages.stdenv.cc.bintools # For linking code at run-time
   ] ++ (optional (isl != null) isl)
     ++ (optional (zlib != null) zlib)
```

It will also trigger a rebuild of the world.

The problem is that `mkDerivation` doesn't know how to filter out the unnecessary information for our `default-builder.sh` though I can't think of a better way to design it.

-----

structuredAttrs could perhaps allow us to write a `default-builder.sh` that will hopefully be resilient to this false interpretations of changed inputs.
