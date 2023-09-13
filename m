From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package the maintainer vim and lua updaters
Date: Wed, 13 Sep 2023 08:57:06 +0000
Message-ID: <253714.rc1324201265@nixpkgs.nixlore.dev>
In-Reply-To: <253714.rc1320901763@nixpkgs.nixlore.dev>
References: <253714@nixpkgs.nixlore.dev> <253714.rc1320901763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253714#discussion_r1324201265
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,97 +1,109 @@
> [...]
>  # Import plugin update library from maintainers/scripts/pluginupdate.py
>  ROOT = Path(os.path.dirname(os.path.abspath(inspect.getfile(inspect.currentframe()))))
> -# Ideally, ROOT.(parent^5) points to root of Nixpkgs official tree
> -sys.path.insert(0, os.path.join(ROOT.parent.parent.parent.parent.parent, "maintainers", "scripts"))
>  import pluginupdate
> +import importlib
>  from pluginupdate import run_nix_expr, PluginDesc
> +nvim_treesitter = importlib.import_module("treesitter")

at first I was importing `nvim-treesitter` and python doesnt accept imports with dashes hence the importlib call. After that I just imported "treesitter" and didnt revert the change. Will fix too.
