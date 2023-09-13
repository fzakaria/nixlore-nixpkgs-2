From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package the maintainer vim and lua updaters
Date: Wed, 13 Sep 2023 13:20:11 +0000
Message-ID: <253714.rc1324505921@nixpkgs.nixlore.dev>
In-Reply-To: <253714.rc1320901167@nixpkgs.nixlore.dev>
References: <253714@nixpkgs.nixlore.dev> <253714.rc1320901167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253714#discussion_r1324505921
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/updater.nix b/pkgs/applications/editors/vim/plugins/updater.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonPath = [
> +    python3Packages.gitpython
> +  ];
> +
> +  dontUnpack = true;
> +
> +  env = lib.optionals updateTreesitter  { NVIM_TREESITTER = "${vimPlugins.nvim-treesitter}/lockfile.json"; };

> not sure what you are referencing to. Any link ?

https://discourse.nixos.org/t/30517

This is the part I was particularly interested about

> Contributer tools, like that for [https://github.com/NixOS/rfcs/pull/140 6](https://github.com/NixOS/rfcs/pull/140), can take advantage of how the code is structured.
