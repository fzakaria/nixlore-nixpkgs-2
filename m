From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-flashback: fix crash on start due to not finding .desktops
Date: Wed, 28 Dec 2022 17:48:06 +0000
Message-ID: <208060.rc1058504336@nixpkgs.nixlore.dev>
In-Reply-To: <208060.patch.800d3b75f05a@nixpkgs.nixlore.dev>
References: <208060@nixpkgs.nixlore.dev> <208060.patch.800d3b75f05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208060#discussion_r1058504336
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> @@ -180,10 +180,13 @@ let
> [...]
> +            # If systemd is used, it doesn't use the environment we set up here and so it can't find the .desktop files.
>              preFixup = ''
>                makeWrapper ${gnome-session}/bin/gnome-session $out \
> -                --add-flags "--session=gnome-flashback-${wmName}" \
> +                --add-flags "--session=gnome-flashback-${wmName} --builtin" \
>                  --set-default XDG_CURRENT_DESKTOP 'GNOME-Flashback:GNOME' \
> +                --prefix PATH : '${lib.makeSearchPath "bin" [ ibus ]}' \
>                  --prefix XDG_DATA_DIRS : '${lib.makeSearchPath "share" ([ wmApplication gnomeSession gnome-flashback ] ++ lib.optional enableGnomePanel gnome-panel)}' \

Something like this might work.

```nix
systemd.user.services.gnome-flashback = {
  environment = {
    ...
  }
}
```

Though it is not clear to me what the problem is – there does not seem to be any significant difference in gnome-flashback-3.44.0…3.46.0 service files or in gnome-session-42.0…43.0.

But using the workaround is probably fine for now.
