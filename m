From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Thu, 03 Sep 2020 13:46:33 +0000
Message-ID: <96697.rc482990098@nixpkgs.nixlore.dev>
In-Reply-To: <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r482990098
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
> @@ -21,27 +25,42 @@ in
> [...]
>      environment.systemPackages = [ x11Fonts ];
> 
> -    environment.pathsToLink = [ "/share/X11-fonts" ];
> +    services.xserver.filesSection = ''
> +      FontPath "${x11Fonts}/share/X11/fonts"
> +    '';
> +
> +    programs.xwayland.defaultFontPath = "${x11Fonts}/share/X11/fonts";

If xwayland is enabled setting `fonts.fontsDir.enable` will implicitly cause a rebuild and a user could be pretty clueless: I would move this to the xwayland module. It may be reasonable to set the default value of `programs.xwayland.defaultFontPath` to
```
optionalString config.fonts.fontDir.enable "/run/current-system/sw/share/X11/fonts"
```
