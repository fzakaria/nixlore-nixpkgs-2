From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: also update nvim-treesitter grammars in the update script
Date: Wed, 09 Nov 2022 14:18:44 +0000
Message-ID: <199553.rc1017997832@nixpkgs.nixlore.dev>
In-Reply-To: <199553.rc1017846325@nixpkgs.nixlore.dev>
References: <199553@nixpkgs.nixlore.dev> <199553.rc1017846325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199553#discussion_r1017997832
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -123,6 +131,18 @@ def main():
> [...]
> +        subprocess.check_call([nvim_treesitter_dir.joinpath("update.py")])
> +
> +        if editor.nixpkgs_repo:
> +            msg = "vimPlugins.nvim-treesitter: update grammars"
> +            print(f"committing to nixpkgs: {msg}")
> +            index = editor.nixpkgs_repo.index
> +            index.add([str(nvim_treesitter_dir.joinpath("generated.nix"))])
> +            index.commit(msg)

`nixpkgs_repo` is `None` if `autocommit` is false
