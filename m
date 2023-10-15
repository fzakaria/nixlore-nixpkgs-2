From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 11:39:03 +0000
Message-ID: <241717.rc1359860952@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359859519@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359859519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359860952
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +  postInstall = ''
> +    # Qt-generated pkg-config files have qtbase's prefix use correct QMAKE_PKGCONFIG_PREFIX, but wrong LIBDIR/INCDIR from qtbase
> +    # I think it's because these load the qt_module feature which overrides the variables in question with paths pointing into qtbase
> +    for pcFile in Lomiri{Gestures,Metrics,Toolkit}.pc; do
> +      substituteInPlace $out/lib/pkgconfig/$pcFile \
> +        --replace "${lib.getLib qtbase}/lib" "\''${prefix}/lib" \
> +        --replace "${lib.getDev qtbase}/include" "\''${prefix}/include"
> +    done

Normally yes, but this [loads Qt's internal `qt_module` feature](https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/1.3.5011/features/lomiri_qt_module.prf?ref_type=tags#L13) to setup Qt module stuff and generate the pkg-config files. Said feature [overrides those variables](https://github.com/qt/qtbase/blob/da6e958319e95fe564d3b30c931492dd666bfaff/mkspecs/features/qt_module.prf#L272-L305) no matter what they're set to. The only untouched one is `QMAKE_PKGCONFIG_PREFIX`, which I've set in `qmakeFlags`.

Will adjust the comment to clarify that this is an unavoidable variable override.
