From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sat, 30 Apr 2022 14:59:25 +0000
Message-ID: <161788.rc862364657@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc862337295@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc862337295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r862364657
X-GitHub-Login: vlinkz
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

You're right, that's a bad idea. Testing if setting to `QT_QPA_PLATFORM = "$([[ $XDG_SESSION_TYPE = \"wayland\" ]] && echo \"wayland\")";` will work. Although a better solution might be introducing this patch from Fedora into `qtbase`: https://src.fedoraproject.org/rpms/qt5-qtbase/raw/main/f/qtbase-use-wayland-on-gnome.patch
