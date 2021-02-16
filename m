From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Wayland miscellany
Date: Tue, 16 Feb 2021 19:22:29 +0000
Message-ID: <113319.c780062573@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319#issuecomment-780062573
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113319` at f529ec39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- oguri <https://gist.github.com/88614fa34ed5a7214de7175a99f91248>
- wlogout <https://gist.github.com/5cfdd485ca7bccce61dfe77bd8edeeee>

--------

Result of `nixpkgs-review pr 113319` at f529ec39 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- oguri <https://gist.github.com/e862e86d03fc8a024d1d56b081d5f0b6>
- wlogout <https://gist.github.com/264b9935aec0c52ba4aa97856018c11a>
- wlr-randr <https://gist.github.com/d34a9d4265e07d6f66e55eaaa4013415>

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/tools/wayland/wlr-randr/default.nix:22:3:
```
   |
22 |   nativeBuildInputs = [ meson ninja cmake pkg-config ];
   |   ^
```
