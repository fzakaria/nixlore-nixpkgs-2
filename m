From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fragments: init at 1.5
Date: Sun, 15 Aug 2021 05:33:47 +0000
Message-ID: <134007.c898998452@nixpkgs.nixlore.dev>
In-Reply-To: <134007@nixpkgs.nixlore.dev>
References: <134007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134007#issuecomment-898998452
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134007` at 9915d402 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- dht
- gnome.fragments
- libtransmission
- libutp
- transmission
- transmission-gtk
- transmission-qt

  2 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/desktops/gnome/apps/fragments/default.nix:51:3:
```
   |
51 |   nativeBuildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/p2p/transmission/default.nix:136:5:
```
    |
136 |     license = lib.licenses.gpl2; # parts are under MIT
    |     ^
```
--------

Result of `nixpkgs-review pr 134007` at 8c936de4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- dht
- gnome.fragments
- libtransmission
- libutp
- transmission
- transmission-gtk
- transmission-qt
