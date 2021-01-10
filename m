From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Sun, 10 Jan 2021 15:38:11 +0000
Message-ID: <108170.rc554584205@nixpkgs.nixlore.dev>
In-Reply-To: <108170.patch.dc9694c78eb3@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev> <108170.patch.dc9694c78eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#discussion_r554584205
X-GitHub-Login: Mic92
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

Does `buildPackages.coreutils` not work both cases?
