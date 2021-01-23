From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Sat, 23 Jan 2021 23:15:33 +0000
Message-ID: <110405.rc563211228@nixpkgs.nixlore.dev>
In-Reply-To: <110405.rc562486382@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.rc562486382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r563211228
X-GitHub-Login: SuperSandro2000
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

The problem with applying patches conditional is that they will bit rot because no one will test them on the next update.
