From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sun, 09 Apr 2023 18:24:08 +0000
Message-ID: <225401.rc1161323680@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1161322517@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1161322517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1161323680
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,93 @@
> +{ stdenvNoCC, lib, writeTextDir, composer, php }@inputs:
> +
> +{ pname
> +, version
> +, buildInputs ? [ ]
> +, nativeBuildInputs ? [ ]
> +, src
> +, vendorOutputHash

I don't know if it's a good idea to have the suffix `Sha256`. Since a hash can be made from different encryption algorithm, I believe it's better to leave it as it is or eventually use `vendorHash` ?
