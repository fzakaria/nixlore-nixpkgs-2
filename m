From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Wed, 13 Oct 2021 20:36:44 +0000
Message-ID: <141448.rc728428248@nixpkgs.nixlore.dev>
In-Reply-To: <141448.patch.3e84ebc84586@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev> <141448.patch.3e84ebc84586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#discussion_r728428248
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -288,7 +290,14 @@ in
> [...]
>  
> -    overrides = self: super: rec {
> +    overrides = self: super: let
> +      wrapStage3 = pkg: (pkg.override {
> +        stdenv = self.makeStaticLibraries self.stdenv;
> +      }).overrideAttrs (oa: {
> +        # Work around faulty stackprotector support in cross bootstrap tools
> +        hardeningDisable = (oa.hardeningDisable or []) ++ [ "stackprotector" ];

See https://github.com/NixOS/nixpkgs/issues/113977 / https://github.com/NixOS/nixpkgs/issues/113977#issuecomment-942048383
