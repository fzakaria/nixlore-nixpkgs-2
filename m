From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Fri, 18 Feb 2022 12:11:40 +0000
Message-ID: <160259.rc809943745@nixpkgs.nixlore.dev>
In-Reply-To: <160259.patch.d65255675854@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev> <160259.patch.d65255675854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#discussion_r809943745
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -34,7 +34,7 @@ _separateDebugInfo() {
>          # firmware blobs in QEMU.)
>          (
>              $OBJCOPY --only-keep-debug "$i" "$dst/${id:0:2}/${id:2}.debug"
> -            $STRIP --strip-debug "$i"
> +            $STRIP --strip-unneeded "$i"

Will this ever be used on macOS? FWIW it supports neither flags.

strip is an area I've noticed where we tend to use non portable flags, maybe it's time to introduce a more bespoke strip wrapper…
