From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Thu, 20 Aug 2020 20:35:08 +0000
Message-ID: <95870.rc474257254@nixpkgs.nixlore.dev>
In-Reply-To: <95870.patch.941b1e7bd8bb@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev> <95870.patch.941b1e7bd8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#discussion_r474257254
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -58,10 +60,20 @@ buildPythonPackage rec {
> [...]
>    doCheck = false; # no setuptools tests for the package
>  
> +  postFixup = ''
> +    mkdir -p "$out/bin"
> +    makeWrapper "${debugger}/bin/${debugger.pname}" "$out/bin/pwntools-gdb"
> +  '';
> +
> +  installCheckPhase = ''

in buildPythonPackage, the `checkPhase` maps to the `installCheckPhase`
```suggestion
  checkPhase = ''
```
