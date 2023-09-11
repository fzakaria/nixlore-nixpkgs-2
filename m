From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package the maintainer vim and lua updaters
Date: Mon, 11 Sep 2023 00:49:52 +0000
Message-ID: <253714.rc1320901167@nixpkgs.nixlore.dev>
In-Reply-To: <253714.patch.901b21c555fa@nixpkgs.nixlore.dev>
References: <253714@nixpkgs.nixlore.dev> <253714.patch.901b21c555fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253714#discussion_r1320901167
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

I don't think that would work, since that package would build before the vim plugins are updated, and this nvim-treesitter would be from before the update.

Maybe we don't want this, and we should just wait for the nixpkgs CLI which would possibly make running maintainer scripts easier
