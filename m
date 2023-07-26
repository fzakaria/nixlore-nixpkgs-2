From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polaris-web: use buildNpmPackage
Date: Wed, 26 Jul 2023 15:31:48 +0000
Message-ID: <245489.rc1275150809@nixpkgs.nixlore.dev>
In-Reply-To: <245489.rc1274425926@nixpkgs.nixlore.dev>
References: <245489@nixpkgs.nixlore.dev> <245489.rc1274425926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245489#discussion_r1275150809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/web.nix b/pkgs/servers/polaris/web.nix
> @@ -1,65 +1,31 @@
> [...]
> +    hash = "sha256-mhrgHNbqxLhhLWP4eu1A3ytrx9Q3X0EESL2LuTfgsBE=";
>    };
>  
> +  npmDepsHash = "sha256-lScXbxkJiRq5LLFkoz5oZsmKz8I/t1rZJVonfct9r+0=";
> +
>    nativeBuildInputs = [
> -    nodejs
> +    nodePackages.node-gyp-build

Turns out https://github.com/parcel-bundler/watcher is not used by polaris-web 67 anymore, so it's not necessary for now. Anyway, there are many more ways npm packages ship binaries and it's basically impossible to catch all of those and build them manually.
