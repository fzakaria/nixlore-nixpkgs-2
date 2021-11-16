From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 16 Nov 2021 12:48:06 +0000
Message-ID: <146058.rc750238029@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc749218460@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc749218460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r750238029
X-GitHub-Login: arcz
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

I double checked and the build fails for me after removing `SHELL=$SHELL`. Maybe the default build script sets that up so after you moved things around it's no longer needed?
