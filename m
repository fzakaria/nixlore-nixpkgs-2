From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Deduplicate bintools wrapper for multilib support
Date: Tue, 12 Apr 2022 14:13:28 +0000
Message-ID: <166947.rc848488680@nixpkgs.nixlore.dev>
In-Reply-To: <166947.patch.13f3ad67e26d@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev> <166947.patch.13f3ad67e26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947#discussion_r848488680
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12206,39 +12206,47 @@ with pkgs;
> [...]
> +          /**/ if cc.isGNU   or false then glibc_multi_gcc
> +          else if cc.isClang or false then glibc_multi_clang
> +          else throw "unknown C compiler, cannot make multilib wrapper";
> +        bintoolsMulti = cc.bintools.override {
> +          inherit libc;
> +        };
> +      in
> +        lowPrio (wrapCCWith {

@Ericson2314, I believe we are overwriting some of `clang`'s attributes when creating a CC from scratch through `wrapCCWith`.

I'm still thinking of a cleaner way to achieve this, but this small PoC solves a clang's inability to find its own stdlib includes:

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65fac823e68..92ceb70ddbc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12222,6 +12222,7 @@ with pkgs;
           inherit libc;
         };
       in
+        if cc.isGNU then
         lowPrio (wrapCCWith {
           inherit libc gccForLibs;
 
@@ -12242,7 +12243,11 @@ with pkgs;
           extraBuildCommands = ''
             echo "dontMoveLib64=1" >> $out/nix-support/setup-hook
           '';
-        });
+        }) else
+        cc.override {
+          inherit libc gccForLibs;
+          bintools = bintoolsMulti;
+        };
 
 
   gcc_multi = wrapCCMulti gcc;
```

This fixes the includes but `clang`'s still cannot find `libgcc`
