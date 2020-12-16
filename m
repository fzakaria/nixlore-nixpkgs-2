From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 2.3.4 -> 2.3.5
Date: Wed, 16 Dec 2020 07:08:27 +0000
Message-ID: <106731.rc544056456@nixpkgs.nixlore.dev>
In-Reply-To: <106731.rc541674176@nixpkgs.nixlore.dev>
References: <106731@nixpkgs.nixlore.dev> <106731.rc541674176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106731#discussion_r544056456
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -56,16 +56,16 @@ buildPythonPackage rec {
> [...]
> -      --replace "thinc==7.4.1" "thinc>=7.4.1,<8"
> +      --replace "thinc>=7.4.1,<7.5.0" "thinc>=7.4.1,<8"
>    '';
> 
>    pythonImportsCheck = [ "spacy" ];
> 
> -  passthru.tests = callPackage ./annotation-test {};
> +  passthru.tests.annotation = callPackage ./annotation-test { };

more accurately, nix build commands can also build a set of derivations. This is just one way to organize many tests.
