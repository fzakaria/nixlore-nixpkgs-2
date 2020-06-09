From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.9 -> 0.11
Date: Tue, 09 Jun 2020 14:40:57 +0000
Message-ID: <89927.rc437476678@nixpkgs.nixlore.dev>
In-Reply-To: <89927.rc437474328@nixpkgs.nixlore.dev>
References: <89927@nixpkgs.nixlore.dev> <89927.rc437474328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89927#discussion_r437476678
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -1,16 +1,17 @@
> [...]
> +    sha256 = "16ms3ijcihb88j3x6cl8cbvhia72afmfcphczb9cfwr0gbc22chx";
>    };
>  
>    setupHook = [ ./setup-hook.sh ];
>  
> -  doCheck = false; # fails 8 out of 24 tests, problems when loading libc.so.6
> +  # fails 8 out of 24 tests, problems when loading libc.so.6
> +  doCheck = stdenv.name == "stdenv-linux" || stdenv.name == "stdenv-darwin";

Testa fail on boostrapping stdenvs, this makes sure we only run tests after the final stdenv is built.

It would be better if we had stdenv.isBootstrapping.
