From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Sat, 24 Apr 2021 06:32:35 +0000
Message-ID: <120289.rc619598752@nixpkgs.nixlore.dev>
In-Reply-To: <120289.rc618901955@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.rc618901955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r619598752
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
> @@ -12,22 +13,27 @@ buildPythonPackage rec {
> [...]
> +    ++ lib.optionals stdenv.isLinux [ alsaUtils libnotify ];
>  
>    checkPhase = ''
>      pytest
>    '';
>  
> +  # Tests search for "afplay" binary which is built in to MacOS and not available in nixpkgs
> +  doCheck = stdenv.isLinux;

Doing some more research, also found [`__impureHostDeps` and `__propagatedImpureHostDeps`](https://github.com/NixOS/nixpkgs/issues/67166). And also some sort of setting(?) for [`allowed-impure-host-deps`](https://github.com/NixOS/nix/blob/fe2bf464cf1cdbed11d4a38f063c4f8b1c922a48/src/libstore/globals.hh#L474).
