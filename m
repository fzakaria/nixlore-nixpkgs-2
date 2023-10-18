From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Wed, 18 Oct 2023 10:28:11 +0000
Message-ID: <241717.rc1363635467@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359746367@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359746367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1363635467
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

[0001-LomiriToolkit-i18n-Locate-locale-via-QStandardPaths-.patch.txt](https://github.com/NixOS/nixpkgs/files/13004227/0001-LomiriToolkit-i18n-Locate-locale-via-QStandardPaths-.patch.txt) is a quick attempt at porting the ki18n way of doing this to LUITK. I think it should work, but it'll need [a setup hook like in ECM](https://github.com/NixOS/nixpkgs/blob/ca012a02bf8327be9e488546faecae5e05d7d749/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh#L60-L98) to bring the paths of QML dependencies into `XDG_DATA_DIRS` (worst case, `/run/current-system/sw/share` is already in there so it would be on-par with current submission), and I'm not sure this is acceptable for upstream as-is.

There might also be [an existing-but-seemingly-underused way of making sure the domains are properly bound](https://gitlab.com/ubports/development/core/lomiri-system-settings/-/blob/d3f6014276c63639c850c6fae4175e34de21d33a/src/qml/MainWindow.qml#L76-77) which might be lower-maintenance, but I haven't played around with that yet.

This is definitely doable, but I'll lack the free time to properly finish this up with proper testing of everything, setup hooks & upstreaming now that new university semester has started. I hope the current submission is flawed but good enough for now.

Edit: I've written a note about this on the Lomiri tracking issue, so we don't forget this issue down the road.
