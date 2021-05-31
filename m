From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Mon, 31 May 2021 10:00:24 +0000
Message-ID: <121606.rc642371907@nixpkgs.nixlore.dev>
In-Reply-To: <121606.patch.6171c77ad3c4@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.patch.6171c77ad3c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r642371907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
> @@ -97,7 +97,10 @@ buildPythonPackage rec {
>        >> qiskit/optimization/__init__.py
>    '';
>  
> -  postInstall = "rm -rf $out/${python.sitePackages}/docs";  # Remove docs dir b/c it can cause conflicts.
> +  # This directory can cause conflicts w/ other packages
> +  postInstall = ''
> +    rm -rf $out/${python.sitePackages}/docs

```suggestion
    rm -r $out/${python.sitePackages}/docs
```
