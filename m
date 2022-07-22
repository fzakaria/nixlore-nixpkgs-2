From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Fri, 22 Jul 2022 02:45:31 +0000
Message-ID: <175510.c1192123130@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1192123130
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically I just combine the `qtbase` `dev` and `out` attributes into a single derivation to please qmake (so that it could find the architecture specifications).

We have similar issue with LibreOffice when building with KDE support where the builder assumes that all components are under the same prefix - and the *fix* was to use `symlinkJoin` to give it all the files it needs.

It's not pretty and really rubs me the wrong way, but it's preferred to having to deal with heavy patching of the build scripts.

```nix
{
  # See `postPatch` for details
  kdeDeps = symlinkJoin {
    name = "libreoffice-kde-dependencies-${version}";
    paths = flatten (map (e: [ (getDev e) (getLib e) ]) [
      qtbase
      qtx11extras
      kconfig
      kcoreaddons
      ki18n
      kio
      kwindowsystem
    ]);
  };
}
```
