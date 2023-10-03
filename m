From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.cffi: 1.15.1 -> 1.16.0
Date: Tue, 03 Oct 2023 12:09:29 +0000
Message-ID: <258785.rc1343996060@nixpkgs.nixlore.dev>
In-Reply-To: <258785.patch.72e16d975c1f@nixpkgs.nixlore.dev>
References: <258785@nixpkgs.nixlore.dev> <258785.patch.72e16d975c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258785#discussion_r1343996060
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -13,11 +13,11 @@
>  
>  if isPyPy then null else buildPythonPackage rec {
>    pname = "cffi";
> -  version = "1.15.1";
> +  version = "1.16.0";

```suggestion
  version = "1.16.0";
  pyproject = true;
```

Let's make it a PEP517 build, as that is the way forward. Please add the required packages for the `build-system` to `nativeBuildInputs`.
