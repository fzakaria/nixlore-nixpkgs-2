From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: add config check option
Date: Mon, 10 Jun 2024 20:06:06 +0000
Message-ID: <260551.rc1633768588@nixpkgs.nixlore.dev>
In-Reply-To: <260551.rc1614202424@nixpkgs.nixlore.dev>
References: <260551@nixpkgs.nixlore.dev> <260551.rc1614202424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260551#discussion_r1633768588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -751,103 +833,17 @@ in
> [...]
> -        '') cfg.virtualHosts) }
> -    '';
> +    environment.etc."prosody/prosody.cfg.lua".source = if cfg.checkConfig then
> +      pkgs.runCommandLocal "prosody.cfg.lua-checked" {
> +        nativeBuildInputs = [ cfg.package ];
> +      } ''
> +        ln -s ${configFile} $out
> +        export NIX_REDIRECTS=/etc/prosody/prosody.cfg.lua=$out \

We may be able to remove that since #314050
