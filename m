From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.hatchling: 1.13.0 -> 1.18.0
Date: Wed, 19 Jul 2023 14:57:29 +0000
Message-ID: <243812.rc1268202930@nixpkgs.nixlore.dev>
In-Reply-To: <243812.r1537301364@nixpkgs.nixlore.dev>
References: <243812@nixpkgs.nixlore.dev> <243812.r1537301364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243812#discussion_r1268202930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trove-classifiers/default.nix b/pkgs/development/python-modules/trove-classifiers/default.nix
> @@ -18,15 +17,16 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  nativeCheckInputs = [
> -    pytestCheckHook
> -  ];
> +  postPatch = ''
> +    sed -i 's/VERSION/${version}/g' setup.py
> +  '';

```suggestion
```
