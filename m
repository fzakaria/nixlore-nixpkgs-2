From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 13 Mar 2023 21:51:18 +0000
Message-ID: <193679.rc1134652605@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1134652605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  patches = [
> +    # Fix import issues: 'handlers.nim:11:27 Error: cannot open file: ../../../../waku/v2/node/waku_node'
> +    (fetchurl {
> +      url = "https://github.com/waku-org/nwaku/commit/0bf8d573a7f85e67c34d21176edfbe9aa893de11.patch";
> +      sha256 = "sha256-gU4bdoezZlqhPAa0ItUB1+CuBHraJWFzwnLwQmDB6Rk=";
> +    })
> +  ];
> +

```suggestion

  nativeBuildInputs = lib.optionals stdenv.isDarwin [
    cmake
  ];

```

```
make[1]: [Makefile:181: libnatpmp.a] Error 127 (ignored)
Building: install/usr/lib/libunwind.a
CMake not installed. Please run 'brew install cmake'. Aborting.
make[1]: *** [Makefile:145: install/usr/lib/libunwind.a] Error 1
make: *** [Makefile:81: libbacktrace] Error 2
error: builder for '/nix/store/05nin1yirdy6fizc9jmrnvcp9c2finpr-nwaku-0.15.0-e12b7cb4.drv' failed with exit code 2;
```
