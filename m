From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.johnnycanencrypt: fix build
Date: Wed, 05 May 2021 21:14:13 +0000
Message-ID: <121822.rc626901312@nixpkgs.nixlore.dev>
In-Reply-To: <121822.patch.ae3f845c938c@nixpkgs.nixlore.dev>
References: <121822@nixpkgs.nixlore.dev> <121822.patch.ae3f845c938c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121822#discussion_r626901312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
> @@ -39,7 +39,7 @@ buildPythonPackage rec {
>  
>    cargoSha256 = "0ifvpdizcdp2c5x2x2j1bhhy5a75q0pk7a63dmh52mlpmh45fy6r";
>  
> -  LIBCLANG_PATH = llvmPackages.libclang + "/lib";
> +  LIBCLANG_PATH = llvmPackages.libclang.lib + "/lib";

```suggestion
  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
```

Shouldn't this auto detect the right outout?
