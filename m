From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 13 Oct 2021 15:12:17 +0000
Message-ID: <126990.rc728172351@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc727380842@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc727380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r728172351
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgxsdk/ipp-crypto.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "ipp-crypto";
> +    rev = "ipp-crypto_2020_update3";
> +    sha256 = "02vlda6mlhbd12ljzdf65klpx4kmx1ylch9w3yllsiya4hwqzy4b";
> +  };
> +
> +  cmakeFlags = [ "-DARCH=intel64" ] ++ extraCmakeFlags;
> +
> +  nativeBuildInputs = [ cmake python3 nasm ];

this derivation is internal to sgx-sdk, should we still add meta here?
