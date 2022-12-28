From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-flashback: fix crash on start due to not finding .desktops
Date: Wed, 28 Dec 2022 18:01:19 +0000
Message-ID: <208060.rc1058513115@nixpkgs.nixlore.dev>
In-Reply-To: <208060.patch.800d3b75f05a@nixpkgs.nixlore.dev>
References: <208060@nixpkgs.nixlore.dev> <208060.patch.800d3b75f05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208060#discussion_r1058513115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> @@ -180,10 +180,13 @@ let
> [...]
> +            # We need to pass the --builtin flag so that gnome-session invokes gnome-session-binary instead of systemd.
> +            # If systemd is used, it doesn't use the environment we set up here and so it can't find the .desktop files.
>              preFixup = ''
>                makeWrapper ${gnome-session}/bin/gnome-session $out \
> -                --add-flags "--session=gnome-flashback-${wmName}" \
> +                --add-flags "--session=gnome-flashback-${wmName} --builtin" \
>                  --set-default XDG_CURRENT_DESKTOP 'GNOME-Flashback:GNOME' \
> +                --prefix PATH : '${lib.makeSearchPath "bin" [ ibus ]}' \

Is this just done to silence a warning that will disappear when user enables ibus in their configuration?

```
i18n.inputMethod.enabled = "ibus";
i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [ mozc ];
```

If that is the case, we might just want to continue ignoring it like we do with GNOME Shell session.
