From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: 1.1.1l -> 1.1.1m
Date: Sat, 18 Dec 2021 15:30:01 +0000
Message-ID: <150733.rc771836475@nixpkgs.nixlore.dev>
In-Reply-To: <150733.rc771831929@nixpkgs.nixlore.dev>
References: <150733@nixpkgs.nixlore.dev> <150733.rc771831929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150733#discussion_r771836475
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -192,15 +192,15 @@ in {
> [...]
>      patches = [
>        ./1.1/nix-ssl-cert-file.patch
> 
>        (if stdenv.hostPlatform.isDarwin
>         then ./use-etc-ssl-certs-darwin.patch
>         else ./use-etc-ssl-certs.patch)
> -    ] ++ lib.optionals (stdenv.isDarwin) [
> +    ] ++ lib.optionals (stdenv.isDarwin && (builtins.substring 5 5 version) < "m") [

Early-stage openssl certainly builds now. Still building the full loop though.
