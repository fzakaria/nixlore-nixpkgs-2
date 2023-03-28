From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma Wayland not launching with Mesa 23
Date: Tue, 28 Mar 2023 06:40:31 +0000
Message-ID: <223331.c1486298168@nixpkgs.nixlore.dev>
In-Reply-To: <223331@nixpkgs.nixlore.dev>
References: <223331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223331#issuecomment-1486298168
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following Brian's example I made an overlay which was hard to figure out because I didn't want to use a local version nixpkgs.

```nix
final: prev: rec {
  libsForQt5 = prev.libsForQt5.overrideScope' (qt5final: qt5prev:
    let
      plasma5 = qt5prev.plasma5.overrideScope' (pFinal: pPrev: {
        kpipewire = pPrev.kpipewire.override { mesa = prev.mesa_23; };
        kwin = pPrev.kwin.override { mesa = prev.mesa_23; };
        xdg-desktop-portal-kde = pPrev.xdg-desktop-portal-kde.override { mesa = prev.mesa_23; };
      });
    in
    plasma5 // { inherit plasma5; });

  plasma5Packages = libsForQt5;
}
```

It might not be 100% how it should be done, but it got the unstable channel working for me again without rebuilding the world if I simply overrode `mesa` to `mesa_23`.
