From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: change "-stage-static" to "-nolibc" and "-stage-final" to ""
Date: Thu, 26 Oct 2023 22:18:15 +0000
Message-ID: <240596.rc1373874256@nixpkgs.nixlore.dev>
In-Reply-To: <240596.patch.190412587785@nixpkgs.nixlore.dev>
References: <240596@nixpkgs.nixlore.dev> <240596.patch.190412587785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240596#discussion_r1373874256
X-GitHub-Login: Artturin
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
> +    stageNameAddon = if withoutTargetLibc then "-nolibc" else "";

```suggestion
    stageNameAddon = lib.optionalString withoutTargetLibc "-nolibc";
```
