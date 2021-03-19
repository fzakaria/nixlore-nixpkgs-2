From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Fri, 19 Mar 2021 22:27:04 +0000
Message-ID: <116953.rc598004739@nixpkgs.nixlore.dev>
In-Reply-To: <116953.patch.7f91827debe0@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.patch.7f91827debe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598004739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -1,14 +1,39 @@
> [...]
>        inherit version;
>  
> -      buildInputs = [ocaml zlib pcre neko camlp4];
> +      buildInputs = [ zlib pcre neko ]
> +        ++ lib.optional (lib.versionAtLeast version "4.1") [ mbedtls ]
> +        ++ ocamlDependencies version;
>  
>        src = fetchgit {

Can we use fetchFromGitHub?
