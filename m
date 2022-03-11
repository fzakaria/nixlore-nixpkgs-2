From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 11 Mar 2022 15:33:17 +0000
Message-ID: <162538.rc824828261@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r824828261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
> @@ -45,14 +47,22 @@ buildPythonPackage rec {
> [...]
>  
>    checkInputs = [
> +    # avoid infinite recursion pylint -> isort -> pylama
> +    (pylint.override {
> +      isort = isort.overridePythonAttrs (old: {
> +        doCheck = false;
> +      });
> +    })

Normally we put this kind of stuff into pythonPackages.
