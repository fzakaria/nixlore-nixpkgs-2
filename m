From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Thu, 02 Jul 2020 06:14:27 +0000
Message-ID: <91634.rc448770465@nixpkgs.nixlore.dev>
In-Reply-To: <91634.r441375099@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.r441375099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r448770465
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev    = "uuu_${version}";
> +    sha256 = "196blmd7nf5kamvay22rvnkds2v6h7ab8lyl10dknxgy8i8siqq9";
> +  };
> +
> +  preConfigure = "echo ${version} > .tarball-version";
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs       = [ bzip2 libusb1 libzip openssl ];

`nativeBuildInputs` and `buildInputs` go between `src` and `preConfigure`.
