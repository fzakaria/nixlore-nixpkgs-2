From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Fri, 23 Apr 2021 23:30:03 +0000
Message-ID: <120289.rc619540954@nixpkgs.nixlore.dev>
In-Reply-To: <120289.rc618901955@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.rc618901955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r619540954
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

Yeah I couldn't find any reference, either. But to be clear just asking if there's any general pattern for dealing with something _like_ `afplay`, which doesn't seem like it can be packaged but we know it will be there on the target OS.
