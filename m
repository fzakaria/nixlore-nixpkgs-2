From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prance: unbreak
Date: Wed, 24 Mar 2021 15:18:31 +0000
Message-ID: <117481.rc600582969@nixpkgs.nixlore.dev>
In-Reply-To: <117481.patch.42c4e758c068@nixpkgs.nixlore.dev>
References: <117481@nixpkgs.nixlore.dev> <117481.patch.42c4e758c068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117481#discussion_r600582969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prance/default.nix b/pkgs/development/python-modules/prance/default.nix
> @@ -35,18 +35,30 @@ buildPythonPackage rec {
> [...]
>      substituteInPlace setup.py \
>        --replace "tests_require = dev_require," "tests_require = None,"
> +    substituteInPlace setup.py \
> +      --replace "chardet~=4.0" ""
> +    substituteInPlace setup.py \
> +      --replace "semver~=2.13" ""
> +    substituteInPlace setup.cfg \
> +      --replace "--cov-fail-under=90" ""

```suggestion
    substituteInPlace setup.py \
      --replace "tests_require = dev_require," "tests_require = None," \
      --replace "chardet~=4.0" "chardet" \
      --replace "semver~=2.13" "semver" \
    substituteInPlace setup.cfg \
      --replace "--cov-fail-under=90" ""
```
