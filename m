From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Sun, 10 Jan 2021 18:42:45 +0000
Message-ID: <108170.rc554606442@nixpkgs.nixlore.dev>
In-Reply-To: <108170.rc554584205@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev> <108170.rc554584205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#discussion_r554606442
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -31,7 +31,12 @@ let
> [...]
>          done
>        '' + optionalString (versionAtLeast version "1.1.1") ''
> -        substituteInPlace config --replace '/usr/bin/env' '${coreutils}/bin/env'
> +        substituteInPlace config --replace '/usr/bin/env' '${
> +          if stdenv.hostPlatform == stdenv.buildPlatform then
> +            coreutils
> +          else
> +            buildPackages.coreutils

I was worried about this line https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L403 where coreutils is being overriden and didn't realise it is actually the same thing. I will make correction.
