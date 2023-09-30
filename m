From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sat, 30 Sep 2023 15:11:39 +0000
Message-ID: <258152.rc1341973004@nixpkgs.nixlore.dev>
In-Reply-To: <258152.patch.c227dfeee8bb@nixpkgs.nixlore.dev>
References: <258152@nixpkgs.nixlore.dev> <258152.patch.c227dfeee8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152#discussion_r1341973004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
> @@ -55,9 +55,10 @@ buildPythonPackage rec {
>      "-fno-lto"  # work around https://github.com/NixOS/nixpkgs/issues/19098
>    ]);
>  
> -  propagatedBuildInputs = [
> -    numpy
> -  ];
> +  passthru.optional-dependencies = {
> +    # https://github.com/maxbachmann/RapidFuzz/blob/main/setup.py

```suggestion
```
otherwise we might need to update this in the future which might be forgotten
