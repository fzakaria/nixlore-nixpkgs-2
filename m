From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.8.0 -> 8.8.1
Date: Mon, 07 Nov 2022 23:43:53 +0000
Message-ID: <198701.rc1016005130@nixpkgs.nixlore.dev>
In-Reply-To: <198701.rc1009044255@nixpkgs.nixlore.dev>
References: <198701@nixpkgs.nixlore.dev> <198701.rc1009044255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198701#discussion_r1016005130
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30478,7 +30478,10 @@ with pkgs;
>  
>    ninjas2 = callPackage ../applications/audio/ninjas2 {};
>  
> -  nncp = callPackage ../tools/misc/nncp { };
> +  nncp = (
> +    if stdenv.isDarwin
> +    then darwin.apple_sdk_11_0.callPackage
> +    else callPackage) ../tools/misc/nncp { };

Sorry to jump in, in https://github.com/NixOS/nixpkgs/pull/200033 I was looking at a different package with same error and this didn't help
```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51a52a44915..9d74ffcd8dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16353,7 +16353,7 @@ with pkgs;
 
   bazel-remote = callPackage ../development/tools/build-managers/bazel/bazel-remote { };
 
-  bazel-watcher = callPackage ../development/tools/bazel-watcher {
+  bazel-watcher = (if stdenv.isDarwin then darwin.apple_sdk_11_0.callPackage else callPackage) ../development/tools/bazel-watcher {
     go = go_1_18;
   };
```
on x86_64-darwin it still gets
```
In file included from /nix/store/gvz6j31hm9hg44xiwb503rbv2gc1x0nw-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/Security.h:87:
/nix/store/gvz6j31hm9hg44xiwb503rbv2gc1x0nw-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecCode.h:35:10: fatal error: 'xpc/xpc.h' file not found
#include <xpc/xpc.h>
         ^~~~~~~~~~~
1 error generated.
compilepkg: error running subcommand external/go_sdk/pkg/tool/darwin_amd64/cgo: exit status 2
Target //ibazel:ibazel failed to build
```
any hints?
