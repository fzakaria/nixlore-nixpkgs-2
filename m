From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Sat, 15 Oct 2022 14:28:17 +0000
Message-ID: <187884.rc996313724@nixpkgs.nixlore.dev>
In-Reply-To: <187884.rc953377839@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev> <187884.rc953377839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#discussion_r996313724
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
> @@ -4,12 +4,16 @@ let mirrors = import ./mirrors.nix; in
> [...]
> -, sha256
> +, sha256 ? ""
> +, hash ? ""
>  , name ? baseNameOf (toString url)
>  }:
>  
> +# assert only one hash is set
> +assert hash != "" -> sha256 == "";

now it's not possible to set the hash to "" and TOFU

It works in fetchurl/default https://github.com/NixOS/nixpkgs/blob/e04579e7cdce875453574a46123b73dfe6db046f/pkgs/build-support/fetchurl/default.nix#L123-L134
