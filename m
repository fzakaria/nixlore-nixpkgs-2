From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Sun, 24 Jul 2022 06:36:52 +0000
Message-ID: <182643.rc928204373@nixpkgs.nixlore.dev>
In-Reply-To: <182643.patch.1653d2e3e20e@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev> <182643.patch.1653d2e3e20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#discussion_r928204373
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -76,10 +61,8 @@ mkYarnPackage rec {
> [...]
> -    pushd node_modules/esbuild
> -    rm bin/esbuild
> -    ln -s ${lib.getBin esbuild-hedgedoc}/bin/esbuild bin/
> -    popd
> +    # TODO: debug why this file is not included in the upstream webpack bundle.
> +    rm node_modules/js-yaml/dist/js-yaml.mjs
>  
>      npm run build

```suggestion
    yarn build
```
