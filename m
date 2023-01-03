From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build on darwin
Date: Tue, 03 Jan 2023 20:08:17 +0000
Message-ID: <208918.rc1060918365@nixpkgs.nixlore.dev>
In-Reply-To: <208918.patch.c8df1da27168@nixpkgs.nixlore.dev>
References: <208918@nixpkgs.nixlore.dev> <208918.patch.c8df1da27168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208918#discussion_r1060918365
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -21,6 +22,37 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/ziglang/zig/commit/304eb54169ad9b6d7fc278807df39ef68e76202f.patch";
> +      hash = "sha256-PwxyDDUB2P0GYYzASHXVDATx+pydkIpSQQxOomNB+h4=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    for patch in ${toString patches'}; do
> +      patch -p1 < $patch || true

Why do you use `patch -p1` manually? Can't you just extend the list of `patches` with the calls to `fetchurl`?
