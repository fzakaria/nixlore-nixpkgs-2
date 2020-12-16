From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.15.1 -> 2.16.0
Date: Wed, 16 Dec 2020 16:24:51 +0000
Message-ID: <106773.rc544437708@nixpkgs.nixlore.dev>
In-Reply-To: <106773.patch.c8d536b8cd4c@nixpkgs.nixlore.dev>
References: <106773@nixpkgs.nixlore.dev> <106773.patch.c8d536b8cd4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106773#discussion_r544437708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -6,7 +6,8 @@ let
>      prePatch = (attrs.prePatch or "") + ''
>        rm -f azure_bdist_wheel.py tox.ini
>        substituteInPlace setup.py \
> -        --replace "wheel==0.30.0" "wheel"
> +        --replace "wheel==0.30.0" "wheel" \
> +        --replace "cryptography>=2.3.1,<3.0.0" "cryptography==3.3.1"

this should be safe
```suggestion
        --replace "cryptography>=2.3.1,<3.0.0" "cryptography"
```
