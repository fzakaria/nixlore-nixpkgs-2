From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: use pytestCheckHook & disable failing tests
Date: Mon, 28 Aug 2023 12:13:02 +0000
Message-ID: <251923.rc1307345377@nixpkgs.nixlore.dev>
In-Reply-To: <251923.rc1307317869@nixpkgs.nixlore.dev>
References: <251923@nixpkgs.nixlore.dev> <251923.rc1307317869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251923#discussion_r1307345377
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -106,10 +106,31 @@ in buildPythonPackage rec {
>      typing-extensions
>    ];
>  
> -  checkPhase = ''
> +  checkPhase = let
> +    # https://github.com/numpy/numpy/issues/24548
> +    disabledTests = lib.optionals stdenv.isx86_32 [

Updated
