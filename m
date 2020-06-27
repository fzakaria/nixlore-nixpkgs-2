From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Sat, 27 Jun 2020 18:13:00 +0000
Message-ID: <91634.rc446552199@nixpkgs.nixlore.dev>
In-Reply-To: <91634@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r446552199
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev    = version;
> +    sha256 = "196blmd7nf5kamvay22rvnkds2v6h7ab8lyl10dknxgy8i8siqq9";
> +  };
> +
> +  preConfigure = "echo ${version} > .tarball-version";
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs       = [ bzip2 libusb1 libzip openssl pkg-config ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
  buildInputs       = [ bzip2 libusb1 libzip openssl ];
```

> build time only dependencies are declared in `nativeBuildInputs`

https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-packages

I'm pretty sure `pkg-config` is only needed at build-time.
