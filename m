From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Mon, 15 Nov 2021 11:07:00 +0000
Message-ID: <146058.rc749220743@nixpkgs.nixlore.dev>
In-Reply-To: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r749220743
X-GitHub-Login: veehaitch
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

I think it's fine to do the regular fixup routines. As opposed to the AESM service, there are no prebuilt and signed binaries involved, are there?
