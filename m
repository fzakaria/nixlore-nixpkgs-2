From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: add udev rules of driver packages
Date: Sun, 19 Sep 2021 14:26:47 +0000
Message-ID: <105694.rc711753204@nixpkgs.nixlore.dev>
In-Reply-To: <105694.patch.376e02c7214b@nixpkgs.nixlore.dev>
References: <105694@nixpkgs.nixlore.dev> <105694.patch.376e02c7214b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105694#discussion_r711753204
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -308,6 +308,7 @@ in
>      environment.etc.cups.source = "/var/lib/cups";
>  
>      services.dbus.packages = [ cups.out ] ++ optional polkitEnabled cups-pk-helper;
> +    services.udev.packages = config.services.printing.drivers;

```suggestion
    services.udev.packages = cfg.drivers;
```
