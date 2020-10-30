From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: make reproducible
Date: Fri, 30 Oct 2020 18:46:42 +0000
Message-ID: <102156.rc515308995@nixpkgs.nixlore.dev>
In-Reply-To: <102156.rc515290336@nixpkgs.nixlore.dev>
References: <102156@nixpkgs.nixlore.dev> <102156.rc515290336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102156#discussion_r515308995
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -140,9 +146,12 @@ in stdenv.mkDerivation rec {
>         libfile="$out/lib/lib$libname.so"
>         LD_LIBRARY_PATH=$out/lib:${nspr.out}/lib \
>       '') + ''
> -        ${nss}/bin/shlibsign -v -i "$libfile"
> +        # NOTE: this makes the build not reproducible.
> +        # ${nss}/bin/shlibsign -v -i "$libfile"

Yes, that was a mistake. Thanks for double-checking :)
