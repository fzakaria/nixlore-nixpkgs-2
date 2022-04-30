From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sat, 30 Apr 2022 09:53:26 +0000
Message-ID: <161788.rc862337295@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r862337295
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
> @@ -0,0 +1,59 @@
> [...]
> +  qt5 = {
> +    enable = true;
> +    platformTheme = "gnome";
> +  };
> +
> +  # Fix scaling for calamares
> +  environment.sessionVariables = {
> +    QT_QPA_PLATFORM = "wayland";

Will this work if someone boots into xorg session, e.g. on unsupported hardware? (You can simulate using `services.xserver.displayManager.defaultSession = "gnome-xorg";`)
