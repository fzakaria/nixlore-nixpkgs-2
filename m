From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avro-cpp: 1.8.2 -> 1.10.2
Date: Sun, 11 Jul 2021 18:32:59 +0000
Message-ID: <129416.rc667519548@nixpkgs.nixlore.dev>
In-Reply-To: <129416.rc667513399@nixpkgs.nixlore.dev>
References: <129416@nixpkgs.nixlore.dev> <129416.rc667513399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129416#discussion_r667519548
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libserdes/default.nix b/pkgs/development/libraries/libserdes/default.nix
> @@ -28,6 +29,14 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "GEN_PKG_CONFIG=y" ];
>  
> +  patches = [
> +    # Fix compatibility with Avro master branch
> +    (fetchpatch {
> +      url = "https://github.com/confluentinc/libserdes/pull/17.patch";

Updated. But i guess this only works because there is only one commit.
