From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 11:29:04 +0000
Message-ID: <241717.rc1359859519@nixpkgs.nixlore.dev>
In-Reply-To: <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359859519
X-GitHub-Login: wineee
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

```suggestion
```

You can set path for  Qt-generated pkg-config files by qmakeFlags
```
 "QMAKE_PKGCONFIG_INCDIR=${placeholder "dev"}/include"
 "QMAKE_PKGCONFIG_LIBDIR=${placeholder "out"}/lib"
```
