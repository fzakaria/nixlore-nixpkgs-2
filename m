From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polaris-web: use buildNpmPackage
Date: Wed, 26 Jul 2023 10:16:53 +0000
Message-ID: <245489.rc1274735411@nixpkgs.nixlore.dev>
In-Reply-To: <245489.rc1274425926@nixpkgs.nixlore.dev>
References: <245489@nixpkgs.nixlore.dev> <245489.rc1274425926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245489#discussion_r1274735411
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

Oh I admittedly had to look up what node-gyp-build was again, but this is the thing that basically checks whether prebuilt binaries exist in the downloaded package and uses them (if a compatible addon build is found) and runs its own `node-gyp rebuild` if not

I'm wondering if we should just make a fake `node-gyp-build` command that just does `node-gyp rebuild`...
