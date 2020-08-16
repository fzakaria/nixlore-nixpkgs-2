From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Sun, 16 Aug 2020 04:45:00 +0000
Message-ID: <93560.rc471064723@nixpkgs.nixlore.dev>
In-Reply-To: <93560.rc471057709@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev> <93560.rc471057709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#discussion_r471064723
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -69,9 +69,9 @@ badPath() {
> [...]
>      test \
>          "$p" != "/dev/null" -a \
> -        "${p:0:${#NIX_STORE}}" != "$NIX_STORE" -a \
> -        "${p:0:4}" != "/tmp" -a \
> -        "${p:0:${#NIX_BUILD_TOP}}" != "$NIX_BUILD_TOP"
> +        "${p#${NIX_STORE}}" = "$p" -a \
> +        "${p#${TMP:-/tmp}}" = "$p" -a \
> +        "${p#${NIX_BUILD_TOP}}" = "$p"

I tried quite a few things and spent some time in the man page until I finally managed to come up with that. The really hard part was trying to come up with something that would let you default `TMP` to `/tmp`.  :grin:

Essentially we use the _strip leading prefix of p_ expansion (`${p#<prefix to try and strip>}`} with each of our path prefixes we want the check
* if it manages to strip a leading prefix (string is altered) then we had a leading prefix match and the path is okay
* if it doesn't manage to strip a leading prefix (string isn't altered) then we didn't have a leading prefix match and the path is bad

This is quite flexible as the `<prefix to try and strip>` is itself expanded, so get to use all the power of expansion again when making our prefix to try and strip (in this case, the critical one being we can default `TMP`).
