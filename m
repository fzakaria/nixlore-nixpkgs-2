From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Sat, 21 Jan 2023 07:53:12 +0000
Message-ID: <210686.rc1083259019@nixpkgs.nixlore.dev>
In-Reply-To: <210686.rc1072772794@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev> <210686.rc1072772794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#discussion_r1083259019
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -106,62 +106,36 @@ let
> [...]
>              ::: {.note}
>              These plugins need to be packaged before use, see example.
>              :::
>            '';
>            example = literalExpression ''
> -            let
> -              # Wordpress plugin 'embed-pdf-viewer' installation example
> -              embedPdfViewerPlugin = pkgs.stdenv.mkDerivation {

I would be happy to adapt this to the new format if that is the consensus, however there are three ways I have seen this done, so I was tempted to not give any suggestions via the nixos module examples:
- official modules via `wp4nix` (involves some non-trivial derviation)
- fetchzip (see `pkgs.wordpressPackages.plugins.civicrm`)
- this approach
