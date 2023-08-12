From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pantheon, nixos/cinnamon: Drop qgnomeplatform
Date: Sat, 12 Aug 2023 02:43:56 +0000
Message-ID: <248544.rc1292013180@nixpkgs.nixlore.dev>
In-Reply-To: <248544.rc1291419208@nixpkgs.nixlore.dev>
References: <248544@nixpkgs.nixlore.dev> <248544.rc1291419208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248544#discussion_r1292013180
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -212,11 +212,6 @@ in
>        programs.bash.vteIntegration = mkDefault true;
>        programs.zsh.vteIntegration = mkDefault true;
>  
> -      # Harmonize Qt applications under Cinnamon
> -      qt.enable = true;
> -      qt.platformTheme = "gnome";
> -      qt.style = "adwaita";

I think there is gtk3 the platformtheme in qtbase, I don't think this needs to be specified and you are all set if opening a Qt app uses your icon theme set in cinnamon-settings and opening a file from e.g. kate uses a native GTK file chooser.

But there is no gtk3 the style, I don't think Qt is willing to do it, the default style will be Fusion. Which means this cannot make your Qt apps look and feel matches your GTK theme.

The gtk2 platformtheme & style are [third party](https://github.com/trialuser02/qt6gtk2) projects, that can make Qt apps look and feel matches your GTK theme, but implementation will actually depend on gtk2.
