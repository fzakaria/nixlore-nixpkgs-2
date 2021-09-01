From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Wed, 01 Sep 2021 21:12:49 +0000
Message-ID: <136402.rc700577981@nixpkgs.nixlore.dev>
In-Reply-To: <136402.rc700472609@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.rc700472609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r700577981
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -185,6 +191,18 @@ self = stdenv.mkDerivation {
>      # move libOSMesa to $osmesa, as it's relatively big
>      mkdir -p $osmesa/lib
>      mv -t $osmesa/lib/ $out/lib/libOSMesa*
> +  '' + lib.optionalString enableOpenCL ''
> +    if [ -n "$(shopt -s nullglob; echo "$out"/lib/libMesaOpenCL*)" ]; then

No, I just copied it from the version that didn’t use the enable flag without realising that.
