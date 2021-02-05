From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Darwin platform versions
Date: Fri, 05 Feb 2021 17:39:06 +0000
Message-ID: <111988.rc571137673@nixpkgs.nixlore.dev>
In-Reply-To: <111988.patch.2316ada93f48@nixpkgs.nixlore.dev>
References: <111988@nixpkgs.nixlore.dev> <111988.patch.2316ada93f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111988#discussion_r571137673
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = [ ./darwin-3.1.3.patch ];
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace src/luarocks/core/cfg.lua --subst-var-by 'darwinMinVersion' '${stdenv.hostPlatform.darwinMinVersion}'

```suggestion
  postPatch = lib.optionalString stdenv.targetPlatform.isDarwin ''
    substituteInPlace src/luarocks/core/cfg.lua --subst-var-by 'darwinMinVersion' '${stdenv.targetPlatform.darwinMinVersion}'
```
because we should do this for other -> darwin cross too, I believe?
