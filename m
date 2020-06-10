From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.zimports: add missing setuptools
Date: Wed, 10 Jun 2020 15:55:29 +0000
Message-ID: <90026.rc438232654@nixpkgs.nixlore.dev>
In-Reply-To: <90026.patch.ab146e1ee94c@nixpkgs.nixlore.dev>
References: <90026@nixpkgs.nixlore.dev> <90026.patch.ab146e1ee94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90026#discussion_r438232654
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zimports/default.nix b/pkgs/development/python-modules/zimports/default.nix
> @@ -23,12 +24,21 @@ buildPythonPackage rec {
> [...]
>  
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    PYTHONPATH= $out/bin/zimports --help >/dev/null
> +    runHook postInstallCheck
> +  '';

buildPythonPackage maps the checkPhase to installCheckPhase, and doCheck is true by default.
```suggestion
  checkPhase = ''
    runHook preInstallCheck
    PYTHONPATH= $out/bin/zimports --help >/dev/null
    runHook postInstallCheck
  '';
```
