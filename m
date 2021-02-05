From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: 2020-08-04 -> 2020-12-18
Date: Fri, 05 Feb 2021 00:23:48 +0000
Message-ID: <111976.rc570636925@nixpkgs.nixlore.dev>
In-Reply-To: <111976.patch.c20b92e21f70@nixpkgs.nixlore.dev>
References: <111976@nixpkgs.nixlore.dev> <111976.patch.c20b92e21f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111976#discussion_r570636925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
> @@ -1,22 +1,36 @@
> [...]
>  
> -  cmakeFlags = lib.optional (!withPython) "-DKMSXX_ENABLE_PYTHON=OFF";
> +  mesonFlags = lib.optional (!withPython) "-Dpykms=disabled";
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [ libdrm python ];
> +  # meson uses CMake to find pybind11, it can't seem to find pybind11 otherwise
> +  nativeBuildInputs = [ meson ninja pkg-config pybind11 git cmake ];

Did you try if removing pkg-config works?
