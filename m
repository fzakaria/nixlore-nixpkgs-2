From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 28 Feb 2022 11:59:06 +0000
Message-ID: <161788.rc815825918@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r815825918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-base.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pkgs.glxinfo
> +    # Calamares for graphical installation
> +    pkgs.libsForQt5.kpmcore
> +    pkgs.calamares-nixos
> +    calamares-nixos-autostart
> +    pkgs.calamares-nixos-extensions
> +  ];
> +

```suggestion
  environment.systemPackages = with pkgs; [
    # Include gparted for partitioning disks.
    gparted

    # Include some editors.
    vim
    bvi # binary editor
    joe

    # Include some version control tools.
    git

    # Firefox for reading the manual.
    firefox

    glxinfo
    # Calamares for graphical installation
    libsForQt5.kpmcore
    calamares-nixos
    calamares-nixos-autostart
    calamares-nixos-extensions
  ];
```

Not sure why we need bvi, joe and glxinfo.
