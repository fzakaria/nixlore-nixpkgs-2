From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: made derivation compile when overriding to certain older versions
Date: Fri, 31 Dec 2021 20:45:28 +0000
Message-ID: <152988.rc777054190@nixpkgs.nixlore.dev>
In-Reply-To: <152988.patch.e4650d6d6ca9@nixpkgs.nixlore.dev>
References: <152988@nixpkgs.nixlore.dev> <152988.patch.e4650d6d6ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152988#discussion_r777054190
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -60,24 +60,46 @@ stdenv.mkDerivation rec {
> [...]
> +  + lib.optionalString (version == "2.092.1") ''
>      rm dmd/test/dshell/test6952.d
>    '' + lib.optionalString (builtins.compareVersions "2.092.1" version < 0) ''
>      substituteInPlace dmd/test/dshell/test6952.d --replace "/usr/bin/env bash" "${bash}/bin/bash"
> +  ''
> 
> -  '' + ''
> +  + ''

Unrelated style change. Please undo.
