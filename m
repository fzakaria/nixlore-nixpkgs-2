From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imread: 0.7.0 -> 0.7.4, python3Packages.mahotas: 1.4.10 -> 1.4.11
Date: Mon, 07 Jun 2021 00:06:28 +0000
Message-ID: <124362.rc646207003@nixpkgs.nixlore.dev>
In-Reply-To: <124362.patch.9c0581a47afc@nixpkgs.nixlore.dev>
References: <124362@nixpkgs.nixlore.dev> <124362.patch.9c0581a47afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124362#discussion_r646207003
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
> @@ -1,24 +1,29 @@
> [...]
>  
>    # remove this as soon as https://github.com/luispedro/mahotas/issues/97 is fixed
>    patches = [ ./disable-impure-tests.patch ];
>  
> -  propagatedBuildInputs = [ numpy imread pillow scipy ];
> -  checkInputs = [ nose ];
> +  propagatedBuildInputs = [ numpy imread pillow scipy freeimage ];
> +  checkInputs = [ pytestCheckHook ];

could remove patch
```suggestion
  checkInputs = [ pytestCheckHook ];
  
  disabledTests = [
    "test_ellipse_axes"
    "test_normalize"
    "test_haralick3d"
  ];
```
and please add comment as to why they need to be disabled
