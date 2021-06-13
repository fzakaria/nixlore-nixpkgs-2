From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Sun, 13 Jun 2021 17:29:36 +0000
Message-ID: <126759.rc650554832@nixpkgs.nixlore.dev>
In-Reply-To: <126759.patch.22c0a27d7374@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev> <126759.patch.22c0a27d7374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#discussion_r650554832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -73,9 +73,7 @@ let
>        userHome = config.users.users.${cfg.user}.home;
>      in nameValuePair "borgbackup-job-${name}" {
>        description = "BorgBackup job ${name}";
> -      path = with pkgs; [
> -        borgbackup openssh
> -      ];
> +      path = with pkgs; [ borgbackup openssh ] ++ cfg.extraPackages;

```suggestion
      path = with pkgs; [
        borgbackup openssh
      ] ++ cfg.extraPackages;
```
