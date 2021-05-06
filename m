From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Thu, 06 May 2021 17:55:51 +0000
Message-ID: <119558.c833736668@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-833736668
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, "interesting", it seems like `hardware.opengl.package = (import /srv/nixpkgs/mesa { }).pkgs.mesa.drivers;` isn't usable for testing anymore... I finally decided to rebuild Sway based on `/srv/nixpkgs/mesa` and launching that binary works as expected.

---

I guess the problems come from `egl-wayland` (I wasn't aware of that package so far).
**Edit:** Or not, that seems to be a Nvidia thing for their EGLStreams... ("This is a work-in-progress implementation of a EGL External Platform library to add client-side Wayland support to EGL on top of EGLDevice and EGLStream families of extensions." - so that shouldn't be relevant at all on my AMD based test setup, should be pulled in by XWayland then)
```
$ nix-build -A sway
these derivations will be built:
  /nix/store/0h8zj58ygv9hfk9zy4dfnrnwri5z92wr-fix-paths.patch.drv
  /nix/store/mfsp9vzsyaj1x17bgx5bnfp494z8im58-egl-wayland-1.1.6.drv
  /nix/store/47s0jgqnrcdqh4k43f8g0zqidkngl5v3-xwayland-21.1.1.drv
  /nix/store/bl0kzyvl4nar9rf4yvpy7gavjnlxgd5a-wlroots-0.13.0.drv
  /nix/store/9hdn8910hbgxgs215l6pg1cklkddphxa-sway-unwrapped-1.6.drv
  /nix/store/dy1sfcy3cj5kx29cwzc9y9n2bwqvl2di-sway.drv
  /nix/store/yi99w995cgr1gaajljjsb4dznkrygbg3-sway-1.6.drv
```
