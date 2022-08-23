From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Tue, 23 Aug 2022 18:02:43 +0000
Message-ID: <187884.rc952958753@nixpkgs.nixlore.dev>
In-Reply-To: <187884.patch.0b3e7f063cdc@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev> <187884.patch.0b3e7f063cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#discussion_r952958753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
> @@ -4,12 +4,13 @@ let mirrors = import ./mirrors.nix; in
> [...]
> +, sha256 ? ""
> +, hash ? ""
>  , name ? baseNameOf (toString url)
>  }:
> 
>  import <nix/fetchurl.nix> {
> -  inherit system sha256 name;
> +  inherit system hash sha256 name;

https://github.com/NixOS/nix/blob/master/src/libexpr/fetchurl.nix is not checking if both are set. We should assert that here.
