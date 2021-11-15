From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Mon, 15 Nov 2021 11:03:55 +0000
Message-ID: <146058.rc749218460@nixpkgs.nixlore.dev>
In-Reply-To: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r749218460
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

I wasn't really sure about the purpose of that part. The build and check phase run fine without it. Maybe I'm missing something though.
