From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 01:21:05 +0000
Message-ID: <110405.rc563418032@nixpkgs.nixlore.dev>
In-Reply-To: <110405.rc562486382@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.rc562486382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r563418032
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -1,34 +1,40 @@
> [...]
>      url = "https://sourceware.org/elfutils/ftp/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "17an1f67bfzxin482nbcxdl5qvywm27i9kypjyx8ilarbkivc9xq";
> +    sha256 = "7MQGkU7fM18Lf8CE6+bEYMTW1Rdb/dZojBx42RRriFg=";
>    };
>  
> -  patches = [ ./debug-info-from-env.patch ];
> +  patches = [ ./debug-info-from-env.patch ]
> +    ++ lib.optional stdenv.hostPlatform.isMusl ./musl-compat.patch;

OK, so I switched around the patch stuff to just pull from alpine's git repo, and only conditionally-applying the one making up for musl's lack of error.h, which is the one that causes the null-pointer warning (again, not sure why). also applies a patch that fixes the aarch64 musl build. PTAL.
