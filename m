From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: add settings option
Date: Thu, 01 Jul 2021 04:33:46 +0000
Message-ID: <128724.rc661963269@nixpkgs.nixlore.dev>
In-Reply-To: <128724.rc661944528@nixpkgs.nixlore.dev>
References: <128724@nixpkgs.nixlore.dev> <128724.rc661944528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128724#discussion_r661963269
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -15,6 +36,8 @@ in {
>        '';
>      }];
>  
> +    environment.etc."iwd/main.conf".source = (pkgs.formats.ini {}).generate "main.conf" cfg.settings;

I would want to restart whenever the file changes, so I added a `restartTriggers` entry.
