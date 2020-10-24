From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GNOME polishing from Q.A findings
Date: Sat, 24 Oct 2020 01:00:31 +0000
Message-ID: <101516.rc511221130@nixpkgs.nixlore.dev>
In-Reply-To: <101516.patch.39d159976728@nixpkgs.nixlore.dev>
References: <101516@nixpkgs.nixlore.dev> <101516.patch.39d159976728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101516#discussion_r511221130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
> @@ -9,7 +9,15 @@ with lib;
> [...]
> -  services.xserver.desktopManager.gnome3.enable = true;
> +  services.xserver.desktopManager.gnome3 = {
> +    enable = true;
> +
> +    # Add firefox to shell favorites
> +    extraGSettingsOverrides = ''
> +      [ org.gnome.shell ]
> +      favorite-apps=[ 'firefox.desktop' 'org.gnome.Geary.desktop', 'org.gnome.Music.desktop', 'org.gnome.Photos.desktop', 'org.gnome.Nautilus.desktop', 'org.gnome.Software.desktop' ]

```suggestion
      [org.gnome.shell]
      favorite-apps=[ 'firefox.desktop', 'org.gnome.Geary.desktop', 'org.gnome.Music.desktop', 'org.gnome.Photos.desktop', 'org.gnome.Nautilus.desktop', 'org.gnome.Software.desktop' ]
```
