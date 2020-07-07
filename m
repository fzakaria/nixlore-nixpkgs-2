From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add flake support
Date: Tue, 07 Jul 2020 09:19:51 +0000
Message-ID: <89416.rc450726171@nixpkgs.nixlore.dev>
In-Reply-To: <89416.rc450461184@nixpkgs.nixlore.dev>
References: <89416@nixpkgs.nixlore.dev> <89416.rc450461184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89416#discussion_r450726171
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

Ok. Would it not make sense to make this the default or at least add it to examples?
