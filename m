From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Wed, 24 Nov 2021 03:01:05 +0000
Message-ID: <146058.rc755667028@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc754777613@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc754777613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r755667028
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -19,59 +18,63 @@
> [...]
> -  version = "2.14";
> +  version = "2.14.100.2";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "linux-sgx";
> -    rev = "0cea078f17a24fb807e706409972d77f7a958db9";
> +    rev = "sgx_${concatStringsSep "." (take 2 (splitVersion version))}";

:smile: reproducible builds was the main concern that drove me to `nix` :smile:

Ok, I see, sorry, I overlooked the hash! Totally fine then. As for the commit, I got misled by looking up the tag on GitHub at https://github.com/intel/linux-sgx/commits/sgx_2.14. When checking the tag, you're right, it points to `0cea078f17a24fb807e706409972d77f7a958db9`.
