From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Thu, 16 Sep 2021 18:18:22 +0000
Message-ID: <100057.rc710365545@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r710365545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -183,18 +179,15 @@ in
> [...]
>        ''];
>  
> -      services.xserver.desktopManager.session = singleton {
> -        name = "plasma5";
> -        bgSupport = true;
> -        start = startplasma;
> -      };
> +      services.xserver.displayManager.sessionPackages = [ pkgs.libsForQt5.plasma5.plasma-workspace ];

```suggestion
      services.xserver.displayManager.sessionPackages = [ pkgs.libsForQt5.plasma-workspace ];
```
We don't want to use aliases.
