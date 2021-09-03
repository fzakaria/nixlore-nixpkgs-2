From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: add tmpOnTmpfsSize
Date: Fri, 03 Sep 2021 13:46:36 +0000
Message-ID: <136471.rc701904721@nixpkgs.nixlore.dev>
In-Reply-To: <136471.patch.f45e8d560e39@nixpkgs.nixlore.dev>
References: <136471@nixpkgs.nixlore.dev> <136471.patch.f45e8d560e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136471#discussion_r701904721
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -35,7 +46,7 @@ with lib;
>          what = "tmpfs";
>          where = "/tmp";
>          type = "tmpfs";
> -        mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=50%" ];
> +        mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=${cfg.tmpOnTmpfsSize}" ];

```suggestion
        mountConfig.Options = [ "mode=1777" "strictatime" "rw" "nosuid" "nodev" "size=${toString cfg.tmpOnTmpfsSize}" ];
```
