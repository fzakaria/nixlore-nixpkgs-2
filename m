From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nwg- updates
Date: Sun, 01 Aug 2021 07:12:59 +0000
Message-ID: <132267.c890465795@nixpkgs.nixlore.dev>
In-Reply-To: <132267@nixpkgs.nixlore.dev>
References: <132267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132267#issuecomment-890465795
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132267` at b8707fad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- nwg-launchers
- nwg-menu
- nwg-panel
- nwg-wrapper

--------

Result of `nixpkgs-review pr 132267` at b8707fad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- nwg-launchers
- nwg-menu
- nwg-panel
- nwg-wrapper

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/nwg-launchers/default.nix:47:5:
```
   |
47 |     license = licenses.gpl3;
   |     ^
```
- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/misc/nwg-launchers/default.nix:25:3:
```
   |
25 |   nativeBuildInputs = [
   |   ^
```
