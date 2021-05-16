From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:06:20 +0000
Message-ID: <123053.rc633151643@nixpkgs.nixlore.dev>
In-Reply-To: <123053.patch.033cdffa9ba0@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.patch.033cdffa9ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633151643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/default.nix b/pkgs/os-specific/linux/atop/default.nix
> @@ -9,31 +19,55 @@ stdenv.mkDerivation rec {
>      sha256 = "nsLKOlcWkvfvqglfmaUQZDK8txzCLNbElZfvBIEFj3I=";
>    };
>  
> -  buildInputs = [zlib ncurses];
> +  nativeBuildInputs = if withAtopgpu then [ python3.pkgs.wrapPython ] else [ ];
> +  buildInputs = [ zlib ncurses ] ++ (if withAtopgpu then [ python3 ] else [ ]);
> +  pythonPath = if withAtopgpu then [ python3.pkgs.pynvml ] else [ ];

```suggestion
  nativeBuildInputs = lib.optionals withAtopgpu [ python3.pkgs.wrapPython ];
  buildInputs = [ zlib ncurses ] ++ lib.optionals withAtopgpu [ python3 ];
  pythonPath = lib.optionals withAtopgpu [ python3.pkgs.pynvml ];
```
