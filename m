From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 14:03:10 +0000
Message-ID: <153038.rc780785733@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780785733
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -436,13 +436,14 @@ let
> [...]
> +    thelounge = super.thelounge.overrideAttrs (_: {
>        buildInputs = [ self.node-pre-gyp ];
>        postInstall = ''
>          echo /var/lib/thelounge > $out/lib/node_modules/thelounge/.thelounge_home
>          patch -d $out/lib/node_modules/thelounge -p1 < ${./thelounge-packages-path.patch}
>        '';
> -    };
> +      meta.maintainers = with lib.maintainers; [ winter ];

If setting the maintainer does not work that way I think we should rather drop this commit.
