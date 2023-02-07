From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 07 Feb 2023 21:57:43 +0000
Message-ID: <202347.rc1099305772@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1099305772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -163,44 +163,33 @@ let
> [...]
>  
>        stdenvBootstrapTools = with lib;
> -        genAttrs systemsWithAnySupport
> -          (system: {
> -            inherit
> -              (import ../stdenv/linux/make-bootstrap-tools.nix {
> +        genAttrs systemsWithAnySupport (system:
> +          if hasSuffix "-linux" system then

Can we use stdenv.isLinux?
