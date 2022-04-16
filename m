From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix warning in pkg-config for gio-2.0
Date: Sat, 16 Apr 2022 03:27:38 +0000
Message-ID: <168822.c1100524149@nixpkgs.nixlore.dev>
In-Reply-To: <168822@nixpkgs.nixlore.dev>
References: <168822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168822#issuecomment-1100524149
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `nix-shell -I nixpkgs=$PWD --pure -p pkg-config glib --run 'pkg-config gio-2.0 --libs'` works just fine, that warning probably has more to do with [CMake’s pkg-config module](https://gitlab.kitware.com/cmake/cmake/-/blob/6453bd046ef23798c64333042d76851f15eff2fc/Modules/FindPkgConfig.cmake) – maybe it is calling `pkg-config` somewhat idiosyncratically allowing it to bypass our [pkg-config patch](https://github.com/NixOS/nixpkgs/blob/75ad56bdc927f3a9f9e05e3c3614c4c1fcd99fcb/pkgs/development/tools/misc/pkg-config/requires-private.patch)?

Furthermore, `glib` contains multiple libraries, of which only `gio-2.0` (and transitively `gio-unix-2.0`) require `mount`. So having `util-linux` propagated would add more dependencies than necessary to those projects that only depend e.g. on `glib-2.0`. (Though this is mostly a trivial concern, since majority of projects will probably depend on `gio-2.0`.)

But really, stuff in `Requires.private`, according to our interpretation of pkg-config, should not be needed unless statically linking, and there, we [propagate the dependencies automatically](https://github.com/NixOS/nixpkgs/blob/3e2429381044368549efe4d91d482341db5e59f7/pkgs/stdenv/adapters.nix#L115).

So I would either continue ignoring the warning or try to patch CMake (and any packages that vendor the CMake module.
