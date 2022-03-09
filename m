From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Wed, 09 Mar 2022 23:54:58 +0000
Message-ID: <162538.rc823203639@nixpkgs.nixlore.dev>
In-Reply-To: <162538.patch.d2ce22d91d5a@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.patch.d2ce22d91d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r823203639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stone/default.nix b/pkgs/development/python-modules/stone/default.nix
> @@ -11,24 +12,23 @@ buildPythonPackage rec {
> [...]
> -      --replace "pytest-runner == 5.2.0" "pytest-runner" \
> -      --replace "pytest < 5" "pytest"
> -    substituteInPlace test/requirements.txt \
> -      --replace "coverage==5.3" "coverage"
> +    sed -i '/pytest-runner/d' setup.py
>    '';
> 
>    nativeBuildInputs = [ pytest-runner ];

That could also be dropped if we remove the requirement.

If I wouldn't still be building the branch I could try myself but staging is taking a bit...
