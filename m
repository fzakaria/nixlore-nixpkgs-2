From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 07:44:01 +0000
Message-ID: <241717.rc1359804551@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359749684@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359749684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359804551
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +    ]}; do
> +      sed -i -e "/$badUnitTest/d" tests/unit/unit.pro
> +    done
> +
> +    # These tests don't fail explicitly, but issue warnings that the test suite doesn't expect, which it turns into errors
> +    for unexpectedWarningTest in ${lib.strings.concatStringsSep "" [
> +      # qml/Lomiri/Components/1.2/Toolbar.qml:96: TypeError: Cannot read property 'locked' of null
> +      # I don't know QML enough to fix this, upstream supposedly knows about this already

The note was from [a Debian patch](https://salsa.debian.org/ubports-team/lomiri-ui-toolkit/-/blob/362d58baddb1d9c818d1846eaaa59b6390fee550/debian/patches/2002_exclude-dodgy-tests-for-now.patch#L3), I think this refers to https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/9. Will add the link.
