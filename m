From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Fri, 22 Jan 2021 20:51:06 +0000
Message-ID: <110405.rc562903710@nixpkgs.nixlore.dev>
In-Reply-To: <110405.rc562486382@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.rc562486382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r562903710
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

We could, though the patch adds extra warnings about null pointer derefs in both versions. This is just cribbed from alpine and nearly unmodified, but didn't want to introduce a warning suppress where it's not needed. I could try and work the patch and see if I can make the compiler happy, but it's an unfamilar codebase and wasn't feeling all the way up to it.

Open to any option, applying and suppressing, keeping them separate with a note to come back, or trying to tweak the patch.
