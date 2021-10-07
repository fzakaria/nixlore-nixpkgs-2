From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Thu, 07 Oct 2021 19:42:19 +0000
Message-ID: <140627.rc724479910@nixpkgs.nixlore.dev>
In-Reply-To: <140627.rc724458103@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.rc724458103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r724479910
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/license-expression/default.nix b/pkgs/development/python-modules/license-expression/default.nix
> @@ -1,25 +1,37 @@
> [...]
> +    sha256 = "sha256-hwfYKKalo8WYFwPCsRRXNz+/F8/42PXA8jxbIQjJH/g=";
>    };
> -  postPatch = "patchShebangs ./configure";
>  
> -  propagatedBuildInputs = [ boolean-py ];
> +  dontConfigure = true;
> +
> +  buildInputs = [

Must be `buildInputs` or errors as:
```
ERROR: Could not find a version that satisfies the requirement setuptools_scm[toml]>=4 (from versions: none)
ERROR: No matching distribution found for setuptools_scm[toml]>=4
```
