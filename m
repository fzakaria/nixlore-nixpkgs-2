From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Sat, 04 Dec 2021 13:07:37 +0000
Message-ID: <146058.rc762424942@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc762424055@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc762424055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r762424942
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -46,25 +46,26 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
> +    autoconf
> +    automake
>      cmake
> +    file
>      git
> +    nasm
> +    ncurses

Very good question. I just built the derivation without it and it turns out: it is not required. Going to remove it.
