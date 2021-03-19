From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] pythonPackages.*: switch many packages to disabledTestPaths
Date: Fri, 19 Mar 2021 20:06:09 +0000
Message-ID: <115365.rc597945688@nixpkgs.nixlore.dev>
In-Reply-To: <115365.rc593928873@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev> <115365.rc593928873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365#discussion_r597945688
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
> @@ -26,16 +26,18 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ cffi ];
>  
> +  checkInputs = [ pytestCheckHook pyserial ];
> +
>    installCheckPhase = ''
>      # we want to import the installed module that also contains the compiled library
> -    rm -rf smbus
> +    rm -r smbu

No, I mean `smbu` -> `smbus`
