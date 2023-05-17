From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Python package set bootstrap update
Date: Wed, 17 May 2023 17:35:59 +0000
Message-ID: <232451.rc1196858386@nixpkgs.nixlore.dev>
In-Reply-To: <232451.patch.850eae109ca0@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev> <232451.patch.850eae109ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451#discussion_r1196858386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flit-core/default.nix b/pkgs/development/python-modules/flit-core/default.nix
> @@ -20,11 +25,27 @@ buildPythonPackage rec {
>      cd flit_core
>    '';
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    ${python.interpreter} -m flit_core.wheel

Don't we need forBuild here?

```suggestion
    ${python.pythonForBuild.interpreter} -m flit_core.wheel
```
