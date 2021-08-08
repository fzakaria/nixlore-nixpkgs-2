From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: 2020-08-04 -> 2021-07-26 unbreak
Date: Sun, 08 Aug 2021 00:33:08 +0000
Message-ID: <132950.rc684694381@nixpkgs.nixlore.dev>
In-Reply-To: <132950.patch.69c5f6fb8f30@nixpkgs.nixlore.dev>
References: <132950@nixpkgs.nixlore.dev> <132950.patch.69c5f6fb8f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132950#discussion_r684694381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
> @@ -1,29 +1,43 @@
> [...]
> +    sha256 = "sha256-j+20WY4a2iTKZnYjXhxbNnZZ53K3dHpDMTp+ZulS+7c=";
>    };
>  
> -  cmakeFlags = lib.optional (!withPython) "-DKMSXX_ENABLE_PYTHON=OFF";
> +  # Didn't detect pybind11 without cmake
> +  nativeBuildInputs = [ meson ninja pkg-config ] ++ lib.optionals withPython [ cmake ];
> +  buildInputs = [ libdrm fmt libevdev ]
> +    ++ lib.optionals withPython ( with python3Packages; [ python pybind11 ]);

```suggestion
    ++ lib.optionals withPython (with python3Packages; [ python pybind11 ]);
```
