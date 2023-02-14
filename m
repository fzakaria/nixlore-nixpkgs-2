From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: limit build cores
Date: Tue, 14 Feb 2023 20:50:24 +0000
Message-ID: <216363.c1430356886@nixpkgs.nixlore.dev>
In-Reply-To: <216363@nixpkgs.nixlore.dev>
References: <216363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216363#issuecomment-1430356886
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kind-of liked the load-limiting (`make -l`) in combination with zram, as filling the RAM would gradually increase CPU load and thus limit the make-parallelism, but I got "over-voted" and we don't have it anymore.

with
```diff
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index a5179518f26..87f980b80eb 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -107,7 +107,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmakeFlags+=" -DCMAKE_IGNORE_PATH=${lib.getBin gettext}/bin"
   '' + ''
     # the various components of webkitgtk take a massive amount of memory to build
-    export NIX_BUILD_CORES=$((NIX_BUILD_CORES > 12 ? 12 : NIX_BUILD_CORES))
+    #export NIX_BUILD_CORES=$((NIX_BUILD_CORES > 12 ? 12 : NIX_BUILD_CORES))
+    ninjaFlagsArray+=("-l$NIX_BUILD_CORES")
   '';
 
   nativeBuildInputs = [
```

webkitgtk successfully builds in 34 minutes so maybe this pr should apply that?
