From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Sat, 16 Oct 2021 23:12:37 +0000
Message-ID: <141684.rc730325192@nixpkgs.nixlore.dev>
In-Reply-To: <141684.patch.c634cfdbe992@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev> <141684.patch.c634cfdbe992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#discussion_r730325192
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
> @@ -43,6 +43,9 @@ buildPythonPackage rec {
>      importlib-metadata
>    ];
>  
> +  # Tests fail on Python 3.7 due to importlib using a deprecated interface
> +  doCheck = !(pythonOlder "3.8");

```suggestion
  doCheck = pythonAtLeast "3.8";
```

fwiw
