From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 06:20:34 +0000
Message-ID: <120571.rc619758188@nixpkgs.nixlore.dev>
In-Reply-To: <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r619758188
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -92,6 +95,7 @@ let
>          PrivateTmp = cfg.privateTmp;
>        };
>        environment = {
> +        HOME = "/var/lib/borgbackup";

```suggestion
        BORG_BASE_DIR = "/var/lib/borgbackup";
```
