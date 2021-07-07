From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ryujinx,yuzu-ea,yuzu-mainline}: bump
Date: Wed, 07 Jul 2021 21:24:06 +0000
Message-ID: <129492.rc665715754@nixpkgs.nixlore.dev>
In-Reply-To: <129492.patch.7b75e4000030@nixpkgs.nixlore.dev>
References: <129492@nixpkgs.nixlore.dev> <129492.patch.7b75e4000030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129492#discussion_r665715754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/default.nix b/pkgs/misc/emulators/ryujinx/default.nix
> @@ -79,9 +79,13 @@ in stdenv.mkDerivation rec {
>        --output $out/lib/ryujinx
>      shopt -s extglob
>  
> +    # TODO: fix this hack https://github.com/Ryujinx/Ryujinx/issues/2349
> +    mkdir -p $out/lib/sndio-6
> +    cp ${sndio}/lib/libsndio.so $out/lib/sndio-6/libsndio.so.6

Should we use ln here?
