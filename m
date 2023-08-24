From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workstyle: unstable-2021-05-09 -> unstable-2023-08-23
Date: Thu, 24 Aug 2023 02:41:00 +0000
Message-ID: <250962.rc1303722561@nixpkgs.nixlore.dev>
In-Reply-To: <250962.patch.c113743c077d@nixpkgs.nixlore.dev>
References: <250962@nixpkgs.nixlore.dev> <250962.patch.c113743c077d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250962#discussion_r1303722561
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/workstyle.nix b/pkgs/applications/window-managers/i3/workstyle.nix
> @@ -5,16 +5,26 @@
> [...]
> -    sha256 = "04xds691sw4pi2nq8xvdhn0312wwia60gkd8b1bjqy11zrqbivbx";
> +    rev = "8bde72d9a9dd67e0fc7c0545faca53df23ed3753";
> +    sha256 = "sha256-yhnt7edhgVy/cZ6FpF6AZWPoeMeEKTXP+87no2KeIYU=";
>    };
>  
> -  cargoSha256 = "0xwv8spr96z4aimjlr15bhwl6i3zqp7jr45d9zr3sbi9d8dbdja2";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

```suggestion
    lockFile = ./workstyle-Cargo.lock;
```
I'm not familiar with the i3 ecosystem, but there are many subpackages in the i3 directory.
Could you change this to something like workstyle-Cargo.lock, as other packages may also need Cargo.lock?
