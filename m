From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlrctl: init at 0.2.1
Date: Fri, 21 May 2021 00:31:29 +0000
Message-ID: <123848.c845569525@nixpkgs.nixlore.dev>
In-Reply-To: <123848@nixpkgs.nixlore.dev>
References: <123848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123848#issuecomment-845569525
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123848` at 49b31f8b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wlrctl <https://gist.github.com/eff19275dff71afed671f70d35df8c40>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123848` at 49b31f8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wlrctl

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/wayland/wlrctl/default.nix:4:3:
```
  |
4 |   name = "wlrctl-${version}";
  |   ^
```
Near pkgs/tools/wayland/wlrctl/default.nix:5:3:
```
  |
5 |   version = "0.2.1";
  |   ^
```
- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/tools/wayland/wlrctl/default.nix:13:3:
```
   |
13 |   nativeBuildInputs = [ cmake meson pkg-config scdoc ninja ];
   |   ^
```
