From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Add withPlugins
Date: Fri, 19 Mar 2021 14:09:11 +0000
Message-ID: <116547.rc597707780@nixpkgs.nixlore.dev>
In-Reply-To: <116547.rc596805110@nixpkgs.nixlore.dev>
References: <116547@nixpkgs.nixlore.dev> <116547.rc596805110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116547#discussion_r597707780
X-GitHub-Login: jlesquembre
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

Not sure if it won't work, but the `TSInstallInfo` command reports that no grammars are installed (on my current nvim-treesitter, which is 1-2 weeks old)
