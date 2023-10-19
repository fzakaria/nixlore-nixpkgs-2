From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Thu, 19 Oct 2023 14:36:44 +0000
Message-ID: <254845.rc1365655882@nixpkgs.nixlore.dev>
In-Reply-To: <254845.patch.8d2a5753fd6d@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev> <254845.patch.8d2a5753fd6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#discussion_r1365655882
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
> @@ -1,35 +1,29 @@
> [...]
> -
>    cmakeFlags = [ "-DARCH=intel64" ] ++ extraCmakeFlags;
>  
>    nativeBuildInputs = [
>      cmake
>      nasm
> +    # TODO(phlip9): The most recent `ipp-crypto` version (2021.9) now uses
> +    # OpenSSL v3 so we can avoid this EOL version when sgx-sdk updates.

I managed to build `ipp-crypto` with just `openssl`, don't know yet if everything works at runtime
