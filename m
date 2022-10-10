From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Mon, 10 Oct 2022 21:40:43 +0000
Message-ID: <195197.rc991657199@nixpkgs.nixlore.dev>
In-Reply-To: <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev> <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#discussion_r991657199
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymilter/default.nix b/pkgs/development/python-modules/pymilter/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ bsddb3 pydns ];
> +
> +  preBuild = ''
> +    sed -i 's/import thread/import _thread as thread/' Milter/greylist.py
> +  '';
> +
> +  # requires /etc/resolv.conf
> +  doCheck = false;

We should at least have a `pythonImportsCheck` if we're not going to have the tests enabled.

FWIW see the `libredirect` package and its various uses around nixpkgs for how to provide "fake" files at arbitrary filesystem locations for test suites.
