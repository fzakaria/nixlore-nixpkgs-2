From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 3.3.2 -> 3.4.2
Date: Mon, 08 Feb 2021 19:12:50 +0000
Message-ID: <112402.rc572300849@nixpkgs.nixlore.dev>
In-Reply-To: <112402.rc572280599@nixpkgs.nixlore.dev>
References: <112402@nixpkgs.nixlore.dev> <112402.rc572280599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112402#discussion_r572300849
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -35,15 +34,13 @@ buildPythonPackage rec {
>      cffi
>    ];
>  
> -  buildInputs = [ openssl ]
> +  buildInputs = [ openssl setuptools-rust ]

I was actually never sure about this for `buildPythonPackage`. Is our manual outdated in this regard?

Because e.g. https://nixos.org/manual/nixpkgs/unstable/#python ("15.20.1.2.2. Handling dependencies") states:
> According to the manual, buildPythonPackage uses the arguments buildInputs and propagatedBuildInputs to specify dependencies. If something is exclusively a build-time dependency, then the dependency should be included in buildInputs, but if it is (also) a runtime dependency, then it should be added to propagatedBuildInputs. Test dependencies are considered build-time dependencies and passed to checkInputs.

(I'm also not sure if "According to the manual" in the manual is an accidental self-reference :D)
