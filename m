From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-language-server: Fails to start due to missing `prettier` dependency
Date: Sat, 09 Jan 2021 05:45:33 +0000
Message-ID: <106449.rc554295770@nixpkgs.nixlore.dev>
In-Reply-To: <106449.patch.449100b24a9d@nixpkgs.nixlore.dev>
References: <106449@nixpkgs.nixlore.dev> <106449.patch.449100b24a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106449#discussion_r554295770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -258,5 +258,13 @@ let
>          echo /var/lib/thelounge > $out/lib/node_modules/thelounge/.thelounge_home
>        '';
>      };
> +
> +    yaml-language-server = super.yaml-language-server.overrideAttrs (oldAttrs: {
> +      buildInputs = oldAttrs.buildInputs ++ [ pkgs.makeWrapper ];

makeWrapper belongs into nativeBuildInputs. Not 100% sure this works/applies here.
