From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polaris-web: use buildNpmPackage
Date: Wed, 26 Jul 2023 09:59:13 +0000
Message-ID: <245489.rc1274706667@nixpkgs.nixlore.dev>
In-Reply-To: <245489.rc1274425926@nixpkgs.nixlore.dev>
References: <245489@nixpkgs.nixlore.dev> <245489.rc1274425926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245489#discussion_r1274706667
X-GitHub-Login: lilyinstarlight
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

If the package depends on `node-gyp-build`, it should be in the `devDependencies` in `package.json` (but `node-gyp` itself is included in the nodejs distribution and should not be included)

Does it not do that?
