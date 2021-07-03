From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sat, 03 Jul 2021 09:05:30 +0000
Message-ID: <120571.rc663340483@nixpkgs.nixlore.dev>
In-Reply-To: <120571.rc619840151@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.rc619840151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r663340483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -92,6 +90,7 @@ let
>          PrivateTmp = cfg.privateTmp;
>        };
>        environment = {
> +        BORG_BASE_DIR = userHome;

Actually, we should only set `environment.BORG_BASE_DIR` if using a dynamic user.
