From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Add withPlugins
Date: Fri, 19 Mar 2021 14:46:27 +0000
Message-ID: <116547.rc597737683@nixpkgs.nixlore.dev>
In-Reply-To: <116547.rc596805110@nixpkgs.nixlore.dev>
References: <116547@nixpkgs.nixlore.dev> <116547.rc596805110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116547#discussion_r597737683
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -71,6 +71,35 @@ let
> [...]
> +          let
> +            name = lib.strings.getName drv;
> +          in
> +          {
> +            name =
> +              (lib.strings.removePrefix "tree-sitter-"
> +                (lib.strings.removeSuffix "-grammar" name))
> +              + stdenv.hostPlatform.extensions.sharedLibrary;

LANG_NAME.so is actually a neovim convention so it's valid concern even without nvim-treesitter and actually justifies the wrapper a bit ^^ Maybe other editors dont follow that convention in which case the renaming function could be an argument but maybe it's too early to add this complexity yet.
