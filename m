From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Wed, 24 Aug 2022 07:47:47 +0000
Message-ID: <187884.rc953465242@nixpkgs.nixlore.dev>
In-Reply-To: <187884.rc953377839@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev> <187884.rc953377839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#discussion_r953465242
X-GitHub-Login: dasJ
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

Last time I tried ofborg failed evaluation because of this, although I'm not able to reproduce this locally.
