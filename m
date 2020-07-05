From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 18:36:52 +0000
Message-ID: <92106.rc449906152@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449321838@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449321838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449906152
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -66,21 +67,15 @@ in
> [...]
> -        type = types.str;
> +        type = types.nullOr types.str;
>          default = "770";
>          example = "775";
>          description = ''
>            The permissions to set for download-dir and incomplete-dir.
> -          They will be applied on every service start.
> +          If not null, they will be applied on every service start.

This remark is correct and I think the currently suggested description is better.
