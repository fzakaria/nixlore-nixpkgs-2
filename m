From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Fri, 12 Aug 2022 02:43:34 +0000
Message-ID: <185738.rc944074008@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r944074008
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
> @@ -13,12 +13,37 @@ buildGoModule rec {
> [...]
> +        make all
> +      )
> +    '';
> +
> +    installPhase = ''
> +      mkdir $out
> +      cp -r templates pages static $out/
> +    '';

ideally both of these should invoke their pre- and post-hooks as well. it might not be necessary here right now, but future changes to tooling might require they be called. `installPhase` might also be better off using `install -t`.
