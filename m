From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 18:34:59 +0000
Message-ID: <198606.rc1008908587@nixpkgs.nixlore.dev>
In-Reply-To: <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1008908587
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix
> @@ -0,0 +1,18 @@
> +{ pkgs ? import ../../../../../.. { } }:

Please package `update.py` with Nix using `buildPythonApplication` or simply `writeScriptBin`, instead of a mkShell shell. ~And then we can define `nvim-treesitter.passthru.updateScript` to allow simpler auto-updating.~ I forgot that vim plugins are bulk-updated in another script. Not sure how to inject this script into that though.
