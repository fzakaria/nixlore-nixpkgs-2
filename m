From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Allow the linker to be chosen independently
Date: Fri, 14 May 2021 19:31:08 +0000
Message-ID: <122778.rc632752133@nixpkgs.nixlore.dev>
In-Reply-To: <122778.patch.18c38f8aee73@nixpkgs.nixlore.dev>
References: <122778@nixpkgs.nixlore.dev> <122778.patch.18c38f8aee73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122778#discussion_r632752133
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -48,7 +48,22 @@ in
> [...]
>  
> -  stdenvNoLibs = mkStdenvNoLibs stdenv;
> +  stdenvNoLibs =
> +    if stdenv.hostPlatform != stdenv.buildPlatform && (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isDarwin.useLLVM or false)
> +    then
> +      # We cannot touch binutils or cc themselves, because that will cause
> +      # infinite recursion. So instead, we just choose a libc based on the
> +      # current platform. That meanse we won't respect whatever compiler was

Typo:

```suggestion
      # current platform. That means we won't respect whatever compiler was
```
