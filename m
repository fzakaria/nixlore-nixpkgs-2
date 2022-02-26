From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: deprecate phases
Date: Sat, 26 Feb 2022 22:36:38 +0000
Message-ID: <161270.rc815361498@nixpkgs.nixlore.dev>
In-Reply-To: <161270.patch.63a37b844cc5@nixpkgs.nixlore.dev>
References: <161270@nixpkgs.nixlore.dev> <161270.patch.63a37b844cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161270#discussion_r815361498
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -253,43 +246,31 @@ rec {
> [...]
> -          '';
> -        };
> +          # Rewrite nuked references
> +          sed -e "s|[^( ]*\bsigtool\b|$out/bin/sigtool|g" \
> +            ${bootstrapTools}/bin/codesign > $out/bin/codesign
> +          chmod a+x $out/bin/codesign
> +        '';
> +        # on next bootstrap tools update, use the following:

If we're gonna update the bootstrap-tools archive we should probably do this.
