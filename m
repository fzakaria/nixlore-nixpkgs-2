From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awesomeversion: 21.10.1 -> 21.11.0
Date: Sat, 20 Nov 2021 15:39:07 +0000
Message-ID: <146681.rc753686464@nixpkgs.nixlore.dev>
In-Reply-To: <146681.patch.c591aba83f75@nixpkgs.nixlore.dev>
References: <146681@nixpkgs.nixlore.dev> <146681.patch.c591aba83f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146681#discussion_r753686464
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awesomeversion/default.nix b/pkgs/development/python-modules/awesomeversion/default.nix
> @@ -8,27 +8,35 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace "main" ${version}
>    '';
>  
> -  propagatedBuildInputs = [ requests ];
> +  propagatedBuildInputs = [
> +    requests
> +  ];

It looks like requests is only needed for the development scripts and shouldn't be needed for the package:

https://github.com/ludeeus/awesomeversion/blob/21.11.0/requirements.txt#L9-L10
