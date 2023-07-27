From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm-tss2: allow disabling tests
Date: Thu, 27 Jul 2023 06:41:37 +0000
Message-ID: <245332.rc1275800097@nixpkgs.nixlore.dev>
In-Reply-To: <245332.patch.15c139a20005@nixpkgs.nixlore.dev>
References: <245332@nixpkgs.nixlore.dev> <245332.patch.15c139a20005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245332#discussion_r1275800097
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -70,10 +70,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  configureFlags = lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
> -    "--enable-unit"
> -    "--enable-integration"
> -  ];
> +  preConfigure = lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) ''
> +    if [ ! -z $doCheck ]; then
> +      configureFlagsArray+=('--enable-unit' '--enable-integration')

This would be a good use case for makeDerivation as a function (having a hard time to find the description, but grep for 'mkDerivation.*final'
