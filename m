From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Sat, 21 Nov 2020 10:25:45 +0000
Message-ID: <104401.rc528179156@nixpkgs.nixlore.dev>
In-Reply-To: <104401.rc527940063@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev> <104401.rc527940063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#discussion_r528179156
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -8,17 +8,18 @@
> [...]
> -
> -  # There are no tests on pypi
> -  doCheck = false;
> +  propagatedBuildInputs = [
> +    jinja2
> +    docopt
> +    easywatch
> +  ];

I managed to fix the unit tests! The trick was using the source from github _and_ ignoring path mismatches
