From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build on darwin
Date: Tue, 03 Jan 2023 20:29:25 +0000
Message-ID: <208918.rc1060931945@nixpkgs.nixlore.dev>
In-Reply-To: <208918.rc1060918365@nixpkgs.nixlore.dev>
References: <208918@nixpkgs.nixlore.dev> <208918.rc1060918365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208918#discussion_r1060931945
X-GitHub-Login: wegank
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

Unlike #208826, it would be impossible to save the patches due to their size (for example, 1.7MB for the second patch). A better solution has to be found, for example, replace the files with those from the 0.10.0 tarball. Making this a draft.
