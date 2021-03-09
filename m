From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 21.01.29 -> 21.02.27
Date: Tue, 09 Mar 2021 21:20:26 +0000
Message-ID: <115614.c794469467@nixpkgs.nixlore.dev>
In-Reply-To: <115614@nixpkgs.nixlore.dev>
References: <115614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115614#issuecomment-794469467
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115614` at 5667539c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- shotcut <https://gist.github.com/c413ac5ca98f255c939e979f1c9a6e66>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/video/shotcut/default.nix:98:5:
```
   |
98 |     license = licenses.gpl3;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/video/shotcut/default.nix:37:3:
```
   |
37 |   enableParallelBuilding = true;
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/video/shotcut/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
