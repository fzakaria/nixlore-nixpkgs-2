From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.junitparser: 1.4.1 -> 2.8.0
Date: Sat, 19 Nov 2022 00:08:51 +0000
Message-ID: <200443.rc1026986511@nixpkgs.nixlore.dev>
In-Reply-To: <200443.patch.9d533b4cbb84@nixpkgs.nixlore.dev>
References: <200443@nixpkgs.nixlore.dev> <200443.patch.9d533b4cbb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200443#discussion_r1026986511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junitparser/default.nix b/pkgs/development/python-modules/junitparser/default.nix
> @@ -1,31 +1,27 @@
> [...]
>  
>    propagatedBuildInputs = [ future ];
>  
> -  checkPhase = ''
> -    ${python.interpreter} test.py
> -  '';
> +  # Pypi release does not include the tests folder
> +  doCheck = false;

Then we should not switch to it. We want to run tests otherwise we are a bit clueless if things work at all.
