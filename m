From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 10:32:58 +0000
Message-ID: <141883.rc756764966@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.fcf4c7f4d0e2@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.fcf4c7f4d0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r756764966
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma-for-qt6/default.nix b/pkgs/tools/misc/qarma-for-qt6/default.nix
> @@ -1,6 +1,11 @@
>  /*
>  qt6 build is failing
>  https://github.com/luebking/qarma/issues/41
> +
> +FIXME broken cmake files in qtbase?
> +  #include <QX11Application>
> +  QX11Application: No such file or directory
> +  should be provided by /nix/store/*-qtbase-6.2.1-dev/include/QtGui/qguiapplication_platform.h

cmake is failing here : /

~~todo: is `qimgv` build passing? (also uses cmake)~~ qimgv works

with `  buildFlags = [ "VERBOSE=1" ];`

```
g++ -isystem /nix/store/*-qtbase-6.2.1-dev/include/QtWidgets
```

so

```
/nix/store/*-qtbase-6.2.1-dev/include/QtWidgets/QApplication      # exists
/nix/store/*-qtbase-6.2.1-dev/include/QtWidgets/QX11Application   # no such file
```

~~&rarr; wrong config of qtbase?~~

[bug in qt docs](https://bugreports.qt.io/browse/QTBUG-98654)
