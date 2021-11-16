From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 16 Nov 2021 12:32:23 +0000
Message-ID: <146058.rc750224079@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc749220743@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc749220743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r750224079
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -84,75 +80,189 @@ stdenv.mkDerivation rec {
> [...]
> +    rmdir $installDir || (echo "Error: The directory $installDir still contains unhandled files: $(ls -A $installDir)" >&2 && exit 1)
> +
> +    popd
> +
> +    runHook postInstall
>    '';
>  
> -  dontFixup = true;

right, tbh. I'm not sure why it was needed
