From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dtaidistance: init at 2.3.10
Date: Sun, 01 Oct 2023 18:14:22 +0000
Message-ID: <257845.rc1342169456@nixpkgs.nixlore.dev>
In-Reply-To: <257845.patch.c8a72f1dbf4f@nixpkgs.nixlore.dev>
References: <257845@nixpkgs.nixlore.dev> <257845.patch.c8a72f1dbf4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257845#discussion_r1342169456
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtaidistance/default.nix b/pkgs/development/python-modules/dtaidistance/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-JP/EljFemywgRgspxFzIoHeTtI8gK1SbKgBcGTmzmqw=";
> +  };
> +
> +  nativeBuildInputs = [ cython numpy ];
> +
> +  buildInputs = [ llvmPackages.openmp ];
> +
> +  doCheck = false;

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
  pytestFlagsArray = [
    "$src/tests"
  ];
  
  preCheck = ''
    cd $out
  '';
```
