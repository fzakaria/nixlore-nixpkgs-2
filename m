From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 07:17:21 +0000
Message-ID: <241717.rc1359799096@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359746367@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359746367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359799096
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +    # This could be solved with a reference to the prefix of whoever requests the domain, but the call happens via some automatic Qt / QML callback magic,
> +    # I'm not sure what the best way of injecting that there would be.
> +    # https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/dcb3a523c56a400e5c3c163c2836cafca168767e/src/LomiriToolkit/i18n_p.h#L34
> +    #
> +    # Using /run/current-system/sw/share/locale instead of /usr/share/locale isn't a great
> +    # solution, but at least it should get us working localisations
> +    substituteInPlace src/LomiriToolkit/i18n.cpp \
> +      --replace "/usr" "/run/current-system/sw"

Closest functional & situational equivalent in a similar DE seems to be `ki18n` for KDE, it uses [a less-hardcoded way of finding a matching locale prefix](https://invent.kde.org/frameworks/ki18n/-/blob/3f1ffd29e9df5c1f62b12dd6f8c1f9f0b4ced5a9/src/i18n/kcatalog.cpp#L217-233)? Assuming it works for KDE (haven't tried), I can try to port its method to LUITK and see if that improves things.

Otherwise, our [Cinnamon DE](https://github.com/NixOS/nixpkgs/blob/f320b0d46ee33f521f50d7c6885605714210e5c9/pkgs/desktops/cinnamon/cinnamon-common/default.nix#L163) [packaging](https://github.com/NixOS/nixpkgs/blob/f320b0d46ee33f521f50d7c6885605714210e5c9/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix#L87) also patches such hardcoded locale dirs to `/run/current-system/sw/share/locale`.
