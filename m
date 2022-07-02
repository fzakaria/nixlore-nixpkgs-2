From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sat, 02 Jul 2022 13:27:41 +0000
Message-ID: <179472.rc912363036@nixpkgs.nixlore.dev>
In-Reply-To: <179472.patch.e384d91be48f@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.patch.e384d91be48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r912363036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
> @@ -8,23 +8,24 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>  
>    buildInputs = [ libcbor openssl zlib ]
>      ++ lib.optionals stdenv.isDarwin [ hidapi ]
> -    ++ lib.optionals stdenv.isLinux [ udev ];
> +    ++ lib.optionals stdenv.isLinux [ udev pcsclite.dev ];

The `dev` output should be the default: https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-using-split-packages
