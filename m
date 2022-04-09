From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upwork: 5.6.10.1 -> 5.6.10.7
Date: Sat, 09 Apr 2022 17:15:12 +0000
Message-ID: <166881.rc846659602@nixpkgs.nixlore.dev>
In-Reply-To: <166881.rc846659376@nixpkgs.nixlore.dev>
References: <166881@nixpkgs.nixlore.dev> <166881.rc846659376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166881#discussion_r846659602
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
> @@ -39,13 +39,22 @@ stdenv.mkDerivation rec {
> [...]
>      mv usr $out
>      mv opt $out
> +
> +    # Now it requires these versions of libssl and libcrypto. Fix based on Spotify pkg.
> +    # https://github.com/NixOS/nixpkgs/blob/efea022d6fe0da84aa6613d4ddeafb80de713457/pkgs/applications/audio/spotify/default.nix#L129
> +    mkdir -p $out/lib/upwork
> +    ln -s ${openssl.out}/lib/libssl.so $out/lib/upwork/libssl.so.1.0.0
> +    ln -s ${openssl.out}/lib/libcrypto.so $out/lib/upwork/libcrypto.so.1.0.0

FYI, the result is exactly the same (`openssl` doesn't seem to have a `lib` output). But in the future if someone implements a `lib` output, this will make it future proof.

`getLib` will try `lib` first, than `out` and finally the default output.
