From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 24 Jul 2021 06:50:32 +0000
Message-ID: <130441.rc675959269@nixpkgs.nixlore.dev>
In-Reply-To: <130441.rc674822972@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.rc674822972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r675959269
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -215,6 +238,50 @@ let
> [...]
> +        integer-simple = {};
> +      };
> +
> +      # Get some cache going for MUSL-enabled GHC.
> +      pkgsMusl.haskellPackages =
> +        removePlatforms
> +          [
> +            "aarch64-linux" # aarch64 does not appear to be supported

Ah, yeah, I wasn't sure what was going on here.

With the current status of this PR, I removed this line:

```diff
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 636f0f2b15e..14288b372cb 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -258,7 +258,7 @@ let
       pkgsMusl.haskellPackages =
         removePlatforms
           [
-            "aarch64-linux" # aarch64 does not appear to be supported
             "x86_64-darwin" # musl only supports linux
           ]
           {
```

I then reran `hydra-eval-jobs`:

```console
$ hydra-eval-jobs -I . pkgs/top-level/release-haskell.nix
```

Here's the diff comparing running `hydra-eval-jobs` on `release-haskell.nix` with the current status of this PR vs. making the above change:

```diff
--- current-state    2021-07-24 14:28:55.013105845 +0900
+++ building-on-aarch64    2021-07-24 15:37:46.510185699 +0900
@@ -345373,6 +345373,9 @@
     "system": "x86_64-linux",
     "timeout": 36000
   },
+  "pkgsMusl.haskellPackages.hello.aarch64-linux": {
+    "error": "error: Failed to evaluate ghc-8.10.4: «unsupported»: is not supported on ‘aarch64-linux’"
+  },
   "pkgsMusl.haskellPackages.hello.x86_64-linux": {
     "description": "Hello World, an example package",
     "drvPath": "/nix/store/15dsk39ajxxk71fvp92jjp3cz56qafj8-hello-1.0.0.2.drv",
@@ -345390,6 +345393,9 @@
     "system": "x86_64-linux",
     "timeout": 36000
   },
+  "pkgsMusl.haskellPackages.lens.aarch64-linux": {
+    "error": "error: Failed to evaluate ghc-8.10.4: «unsupported»: is not supported on ‘aarch64-linux’"
+  },
   "pkgsMusl.haskellPackages.lens.x86_64-linux": {
     "description": "Lenses, Folds and Traversals",
     "drvPath": "/nix/store/5yxm6fhlaiq6lw29aypzx5rvir6qirq4-lens-4.19.2.drv",
@@ -345407,6 +345413,9 @@
     "system": "x86_64-linux",
     "timeout": 36000
   },
+  "pkgsMusl.haskellPackages.random.aarch64-linux": {
+    "error": "error: Failed to evaluate ghc-8.10.4: «unsupported»: is not supported on ‘aarch64-linux’"
+  },
   "pkgsMusl.haskellPackages.random.x86_64-linux": {
     "description": "Pseudo-random number generation",
     "drvPath": "/nix/store/k7fhjmvf6ygqm3izzc0i94d2j2rzxib0-random-1.2.0.drv",
```
