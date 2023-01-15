From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Sun, 15 Jan 2023 09:52:36 +0000
Message-ID: <210477.rc1070546617@nixpkgs.nixlore.dev>
In-Reply-To: <210477.patch.88d1f28740fd@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.patch.88d1f28740fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1070546617
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/qt5integration/default.nix b/pkgs/desktops/deepin/library/qt5integration/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    lxqt.libqtxdg
> +    xorg.xcbutilrenderutil
> +    gtest
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/${qtbase.qtPluginPrefix}
> +    cp -r bin/plugins/* $out/${qtbase.qtPluginPrefix}/

```suggestion
    runHook preInstall
    mkdir -p $out/${qtbase.qtPluginPrefix}
    cp -r bin/plugins/* $out/${qtbase.qtPluginPrefix}/
    runHook postInstall
```
