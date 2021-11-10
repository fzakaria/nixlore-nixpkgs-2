From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testpath: fix tests on Darwin
Date: Wed, 10 Nov 2021 10:33:34 +0000
Message-ID: <145276.rc746458026@nixpkgs.nixlore.dev>
In-Reply-To: <145276.patch.a32a76f08273@nixpkgs.nixlore.dev>
References: <145276@nixpkgs.nixlore.dev> <145276.patch.a32a76f08273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145276#discussion_r746458026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
> @@ -17,6 +18,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  preCheck = lib.optionalString stdenv.isDarwin ''
> +      # Work around https://github.com/jupyter/testpath/issues/24
> +      export TMPDIR="/tmp"

```suggestion
    # Work around https://github.com/jupyter/testpath/issues/24
    export TMPDIR="/tmp"
```

And we really cannot use mktemp -d?
