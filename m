From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 16:20:08 +0000
Message-ID: <120571.rc619840151@nixpkgs.nixlore.dev>
In-Reply-To: <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r619840151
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

This should be added to `mkBorgWrapper`, though I really don't like that duplication. Neither do I like `mkBorgWrapper` at all.
