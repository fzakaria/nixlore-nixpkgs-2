From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Wed, 15 Nov 2023 23:07:08 +0000
Message-ID: <241717.rc1394963206@nixpkgs.nixlore.dev>
In-Reply-To: <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1394963206
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,343 @@
> [...]
> +      --replace '_IMPORT_PATH=$BUILD_DIR/qml' '_IMPORT_PATH=$BUILD_DIR/qml:${qtQmlPaths}'
> +
> +    # These tests try to load Suru theme icons, but override XDG_DATA_DIRS / use full paths to load them
> +    substituteInPlace \
> +      tests/unit/visual/tst_visual.cpp \
> +      tests/unit/visual/tst_icon.{11,13}.qml \
> +      tests/unit/visual/tst_imageprovider.11.qml \
> +      --replace '/usr/share' '${ubuntu-themes}/share'

Upstream has informed me that this should be https://gitlab.com/ubports/development/core/suru-icon-theme instead of the old Suru & ubuntu-mobile themes from `ubuntu-themes`. For the sake of not making the dependency chain of PRs needlessly longer, and because this is the only package that will use it directly, I will just include the init for that in this PR.
