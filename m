From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 03:30:44 +0000
Message-ID: <241717.rc1359746367@nixpkgs.nixlore.dev>
In-Reply-To: <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359746367
X-GitHub-Login: Janik-Haag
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

do you know how other desktop environments on nixos handle this?
