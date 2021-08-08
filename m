From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: 2020-08-04 -> 2021-07-26 unbreak
Date: Sun, 08 Aug 2021 00:39:08 +0000
Message-ID: <132950.rc684694827@nixpkgs.nixlore.dev>
In-Reply-To: <132950.rc684694728@nixpkgs.nixlore.dev>
References: <132950@nixpkgs.nixlore.dev> <132950.rc684694728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132950#discussion_r684694827
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
> @@ -1,29 +1,43 @@
> [...]
> -    sha256 = "0xz4m9bk0naawxwpx5cy1j3cm6c8c9m5y551csk88y88x1g0z0xh";
> +    rev = "54f591ec0de61dd192baf781c9b2ec87d5b461f7";
> +    sha256 = "sha256-j+20WY4a2iTKZnYjXhxbNnZZ53K3dHpDMTp+ZulS+7c=";
>    };
>  
> -  cmakeFlags = lib.optional (!withPython) "-DKMSXX_ENABLE_PYTHON=OFF";
> +  # Didn't detect pybind11 without cmake
> +  nativeBuildInputs = [ meson ninja pkg-config ] ++ lib.optionals withPython [ cmake ];

```
kmsxx> Did not find pkg-config by name 'pkg-config'
kmsxx> Found Pkg-config: NO
kmsxx> Found CMake: /nix/store/p1lk3bb1wzyn5v3nw8nyxrc44iy60vwk-cmake-3.19.7/bin/cmake (3.19.7)
kmsxx> WARNING: CMake: Dependency -Wl,--as-needed for fmt target fmt::fmt was not found
kmsxx> Run-time dependency fmt found: YES 7.1.3
kmsxx> Run-time dependency libdrm_omap found: NO (tried cmake)
kmsxx> meson.build:37:0: ERROR: Pkg-config binary for machine MachineChoice.HOST not found. Giving up.
```
