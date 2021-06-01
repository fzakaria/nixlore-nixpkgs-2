From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 10:44:09 +0000
Message-ID: <125180.rc642989495@nixpkgs.nixlore.dev>
In-Reply-To: <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r642989495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> @@ -155,15 +155,38 @@ let
> [...]
> +            dontBuild = true;
> +            dontInstall = true;
> +            dontWrapGApps = true; # We want to do the wrapping ourselves.
> +
> +            preFixup = ''
> +              makeWrapper ${gnome-session}/bin/gnome-session $out \
> +                --add-flags "--session=gnome-flashback-${wmName}" \
> +                --set XDG_CURRENT_DESKTOP "GNOME-Flashback:GNOME" \

Not sure why the original script only defaulted to this value but we might want to keep that, Chesterton’s fence and all.

I would try

```suggestion
                --set XDG_CURRENT_DESKTOP "''${XDG_CURRENT_DESKTOP:-GNOME-Flashback:GNOME}" \
```

and, if that does not work due to escaping, `--set-default`. (Though that one behaves differently when the variable is set but empty.
