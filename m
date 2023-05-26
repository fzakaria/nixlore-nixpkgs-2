From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Fri, 26 May 2023 18:32:07 +0000
Message-ID: <233836.rc1207186219@nixpkgs.nixlore.dev>
In-Reply-To: <233836.patch.9aa6989b6454@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev> <233836.patch.9aa6989b6454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#discussion_r1207186219
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -16,14 +14,20 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ cmake bison flex ];
> +  nativeBuildInputs = [
> +    cmake
> +    bison
> +    flex
> +    util-linux

Instead of using `util-linux` everywhere, the better option is to pick the binaries from `unixtools`.
