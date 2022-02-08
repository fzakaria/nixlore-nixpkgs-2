From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pytest-celery: switch to correct versioned github tarball
Date: Tue, 08 Feb 2022 21:41:18 +0000
Message-ID: <158695.rc802082411@nixpkgs.nixlore.dev>
In-Reply-To: <158695.patch.6b9adcbbe1a5@nixpkgs.nixlore.dev>
References: <158695@nixpkgs.nixlore.dev> <158695.patch.6b9adcbbe1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158695#discussion_r802082411
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-celery/default.nix b/pkgs/development/python-modules/pytest-celery/default.nix
> @@ -1,21 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-vzWwkOS3BLOInaFDk+PegvEmC88ZZ1sG1CmHwhn7r9w=";
>    };
>  
> -  patches = [ ./no-celery.patch ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"celery >= 4.4.0"' ""

Can you add a comment about the infinite recursion this would create?
