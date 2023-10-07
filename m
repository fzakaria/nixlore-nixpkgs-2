From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add package option
Date: Sat, 07 Oct 2023 14:08:37 +0000
Message-ID: <259558.rc1349525771@nixpkgs.nixlore.dev>
In-Reply-To: <259558.patch.bbf7f58b578e@nixpkgs.nixlore.dev>
References: <259558@nixpkgs.nixlore.dev> <259558.patch.bbf7f58b578e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259558#discussion_r1349525771
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -137,7 +137,7 @@ let
>      '');
>  
>    mkBorgWrapper = name: cfg: mkWrapperDrv {
> -    original = "${pkgs.borgbackup}/bin/borg";
> +    original = "${config.services.borgbackup.package}/bin/borg";

```suggestion
    original = getExe config.services.borgbackup.package;
```
