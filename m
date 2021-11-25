From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 09:43:00 +0000
Message-ID: <141883.rc756724681@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.f5b0eb3cf6de@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.f5b0eb3cf6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r756724681
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma-for-qt6/default.qmake.nix b/pkgs/tools/misc/qarma-for-qt6/default.qmake.nix
> @@ -0,0 +1,139 @@
> [...]
> +    qmake -query | grep QT_INSTALL_HEADERS
> +
> +    find /tmp/.config
> +    cat /tmp/.config/QtProject/QMake.conf
> +
> +    echo QT_INSTALL_HEADERS
> +    echo "expected = ${qtbase.dev}/include"
> +    echo "actual   = $(qmake -query QT_INSTALL_HEADERS)"

qmake is failing here

```
cd nixpkgs
nix-build . -A qarmaForQt6Qmake

expected = /nix/store/26k5lszsa2adc2qxj5yqxc06ygbq0zf3-qtbase-6.2.1-dev/include
actual   = /nix/store/52p7a812jmy3fl63f349dq1mwlai3xir-qtbase-6.2.1/include
```

qmake expects qt headers in qtbase $out, but headers are in qtbase $dev

`QT_INSTALL_HEADERS` should be set to `$dev/include` by

```
cd qtbase
./configure -prefix $out -headerdir $dev/include
```

... but this is not working. maybe we must set prefix to / or /nix/store

`qmake2cmake` aka [pro2cmake.py](https://code.qt.io/cgit/qt/qtbase.git/tree/util/cmake/pro2cmake.py) is a workaround to build qmake projects
example project is [qarma](https://github.com/milahu/nixpkgs/blob/qt-6-init/pkgs/tools/misc/qarma-for-qt6/default.nix) &rarr; ```nix-build . -A qarmaForQt6```
