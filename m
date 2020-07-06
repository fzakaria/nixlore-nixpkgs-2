From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add flake support
Date: Mon, 06 Jul 2020 20:26:15 +0000
Message-ID: <89416.rc450461184@nixpkgs.nixlore.dev>
In-Reply-To: <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
References: <89416@nixpkgs.nixlore.dev> <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89416#discussion_r450461184
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -82,11 +98,23 @@ let cfg = config.system.autoUpgrade; in
> [...]
> +        (if cfg.channel == null then
> +          [ "--upgrade" ]
> +        else [
> +          "-I"
> +          "nixpkgs=${cfg.channel}/nixexprs.tar.xz"
> +        ])
> +      else
> +        [ "--flake ${cfg.flake}" ]);

Does this also updates flakes automatically? I thought one has to use `nix flake update --update-input nixpkgs`?
