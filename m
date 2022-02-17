From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Thu, 17 Feb 2022 00:00:15 +0000
Message-ID: <149751.rc808555299@nixpkgs.nixlore.dev>
In-Reply-To: <149751.rc795237657@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.rc795237657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r808555299
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  nativeBuildInputs = lib.filter (x: x != null) ([ cmake boost protobuf python3 pkg-config gtest ]
> +    ++ lib.optional stdenv.isDarwin [ clang clangTools ]
> +    ++ lib.optional stdenv.isLinux [ gcc clangTools ]);
> +
> +  # Filter out null vaules so users can override optional values(such as log4cxx)
> +  buildInputs = lib.filter (x: x != null) ([ boost jsoncpp log4cxx openssl protobuf snappy zstd curl zlib ] ++ lib.optional enablePython [ python3 ]);
> +
> +  # since we cant expand $out in cmakeFlags

I was able to get rid of the variable entirely now.
