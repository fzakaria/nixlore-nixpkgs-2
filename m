From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: skip system() test when not in a sandbox
Date: Thu, 23 Feb 2023 04:47:07 +0000
Message-ID: <216342.rc1115231813@nixpkgs.nixlore.dev>
In-Reply-To: <216342.patch.74b43602bc49@nixpkgs.nixlore.dev>
References: <216342@nixpkgs.nixlore.dev> <216342.patch.74b43602bc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216342#discussion_r1115231813
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -45,16 +53,15 @@ else stdenv.mkDerivation rec {
> [...]
>      '' else ''
> -    $CC -Wall -std=c99 -O3 -fPIC libredirect.c \
> +    $CC \
> +    ''} \
> +      -Wall -std=c99 -O3 -fPIC libredirect.c \
> +      -DENABLE_TEST_SYSTEM=$ENABLE_TEST_SYSTEM \
>        -shared -o "$libName"
> -    ''}

Did another commit get mixed in here somehow?  I don't understand why this is a ~8 line change instead of a ~1 line change, but maybe I'm missing something.
