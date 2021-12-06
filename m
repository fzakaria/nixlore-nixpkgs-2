From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 06 Dec 2021 16:30:46 +0000
Message-ID: <141883.rc763170351@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc756724681@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc756724681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r763170351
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

fixed in a562e71 and dcc58a5
by writing paths to `$dev/bin/qt.conf` in the same folder with `$dev/bin/qmake`

todo: in qmake hook, generate `qt.conf` from `buildInputs`
for example `Qml2Imports = ${qt6.qtdeclarative}/qml`
