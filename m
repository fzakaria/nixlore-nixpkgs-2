From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kde/frameworks: 5.93 -> 5.94
Date: Fri, 20 May 2022 12:18:08 +0000
Message-ID: <173266.rc878084028@nixpkgs.nixlore.dev>
In-Reply-To: <173266.patch.39a77086e1c5@nixpkgs.nixlore.dev>
References: <173266@nixpkgs.nixlore.dev> <173266.patch.39a77086e1c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173266#discussion_r878084028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kapidox.nix b/pkgs/development/libraries/kde-frameworks/kapidox.nix
> @@ -1,9 +1,25 @@
> [...]
>  
>  mkDerivation {
>    pname = "kapidox";
> -  nativeBuildInputs = [ extra-cmake-modules python3 python3.pkgs.setuptools ];
> -  postFixup = ''
> -    moveToOutput bin $bin
> +  buildInputs = with python3.pkgs; [ jinja2 pyyaml requests ];
> +  nativeBuildInputs = with python3.pkgs; [ qtbase setuptools ];

```suggestion
  nativeBuildInputs = [ python3.pkgs.setuptools qtbase ];

  buildInputs = with python3.pkgs; [ jinja2 pyyaml requests ];
```
