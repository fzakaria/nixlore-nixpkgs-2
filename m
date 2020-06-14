From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 14 Jun 2020 09:10:33 +0000
Message-ID: <90058.rc439808375@nixpkgs.nixlore.dev>
In-Reply-To: <90058.rc439769002@nixpkgs.nixlore.dev>
References: <90058@nixpkgs.nixlore.dev> <90058.rc439769002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90058#discussion_r439808375
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
> @@ -62,9 +61,13 @@ stdenv.mkDerivation rec {
> [...]
>        sed -e "s|$lib/lib|/no-such-autogen-lib-path|" -i $f
>      done
> -  '';
>  
> -  #doCheck = true; # 2 tests fail because of missing /dev/tty
> +    # remove /build/** from RPATHs
> +    for f in "$bin"/bin/*; do
> +      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)/build/[^:]*:@\1@g')"

potential fix https://github.com/NixOS/nixpkgs/pull/90284
