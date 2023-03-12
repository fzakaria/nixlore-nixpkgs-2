From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Mar 2023 23:35:09 +0000
Message-ID: <209870.rc1133342771@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1133342771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -249,9 +251,11 @@ stdenv.mkDerivation ({
> [...]
>  
> -  buildFlags = optional
> -    (targetPlatform == hostPlatform && hostPlatform == buildPlatform)
> -    (if profiledCompiler then "profiledbootstrap" else "bootstrap");
> +  buildFlags =
> +    let target =
> +          lib.optionalString (profiledCompiler) "profiled" +
> +          lib.optionalString (targetPlatform == hostPlatform && hostPlatform == buildPlatform && !disableBootstrap) "bootstrap";

```suggestion
    let target = lib.optionalString (profiledCompiler) "profiled"
      + lib.optionalString (targetPlatform == hostPlatform && hostPlatform == buildPlatform && !disableBootstrap) "bootstrap";
```
