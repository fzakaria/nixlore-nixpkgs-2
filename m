From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: change "-stage-static" to "-nolibc" and "-stage-final" to ""
Date: Thu, 26 Oct 2023 23:47:42 +0000
Message-ID: <240596.rc1373930412@nixpkgs.nixlore.dev>
In-Reply-To: <240596.patch.190412587785@nixpkgs.nixlore.dev>
References: <240596@nixpkgs.nixlore.dev> <240596.patch.190412587785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240596#discussion_r1373930412
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -117,8 +117,8 @@ let inherit version;
>  
>      /* Cross-gcc settings (build == host != target) */
>      crossMingw = targetPlatform != hostPlatform && targetPlatform.isMinGW;
> -    stageNameAddon = if withoutTargetLibc then "stage-static" else "stage-final";
> -    crossNameAddon = optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-${stageNameAddon}-";
> +    stageNameAddon = lib.optionalString withoutTargetLibc "-nolibc";
> +    crossNameAddon = optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}${stageNameAddon}-";

```suggestion
    stageNameAddon = optionalString withoutTargetLibc "-nolibc";
    crossNameAddon = optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}${stageNameAddon}-";
```
they should match
