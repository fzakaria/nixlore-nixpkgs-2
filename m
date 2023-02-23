From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{polkit,systemd-coredump}: guard static gid behind state version
Date: Thu, 23 Feb 2023 09:05:04 +0000
Message-ID: <217785.rc1115395954@nixpkgs.nixlore.dev>
In-Reply-To: <217785.patch.f5483464d572@nixpkgs.nixlore.dev>
References: <217785@nixpkgs.nixlore.dev> <217785.patch.f5483464d572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217785#discussion_r1115395954
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
> @@ -67,7 +67,7 @@ in {
>          group = "systemd-coredump";
>        };
>        users.groups.systemd-coredump = {
> -        gid = config.ids.gids.systemd-coredump;
> +        gid = if (lib.versionAtLeast config.system.stateVersion "23.05") then config.ids.gids.systemd-coredump else null;

```suggestion
        gid = mkIf (lib.versionAtLeast config.system.stateVersion "23.05") config.ids.gids.systemd-coredump;
```
