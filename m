From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 16 Nov 2021 13:08:50 +0000
Message-ID: <146058.rc750255580@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc749218460@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc749218460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r750255580
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -84,75 +80,189 @@ stdenv.mkDerivation rec {
> [...]
> -    # Build the SDK installation package.
> -    cd ../..
> +      popd
> +    '';
>  
> -    # Nix patches make so that $(SHELL) defaults to "sh" instead of "/bin/sh".
> -    # The build uses $(SHELL) as an argument to file -L which requires a path.
> -    make SHELL=$SHELL sdk_install_pkg

Yes, you're right:

https://github.com/NixOS/nixpkgs/blob/f8f45750307cc93c6925f485c374818a51c8c5c6/pkgs/stdenv/generic/setup.sh#L1064-L1069
