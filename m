From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPluginsUpdater: add missing nix-prefetch-git dependency
Date: Mon, 09 Oct 2023 13:08:21 +0000
Message-ID: <259005.rc1350286986@nixpkgs.nixlore.dev>
In-Reply-To: <259005.rc1349342374@nixpkgs.nixlore.dev>
References: <259005@nixpkgs.nixlore.dev> <259005.rc1349342374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259005#discussion_r1350286986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -129,9 +131,12 @@ def update(self, args):
>          if self.nvim_treesitter_updated:
>              print("updating nvim-treesitter grammars")
>              nvim_treesitter_dir = ROOT.joinpath("nvim-treesitter")
> -            lockfile = json.load(open(args.nixpkgs.join(NVIM_TREESITTER_GENERATED_FILE, "lockfile.json")))
> +            lockfile = json.load(open(os.path.join(os.environ['NVIM_TREESITTER'], "lockfile.json")))

Here we are not looking for the path of the repo but the nvim-treesitter derivation path right ? 
I.e. `/nix/store/xxxxxxx-nvim-treesitter/lockfile.json`
