From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotab: 1.3.0 -> 1.4.2
Date: Mon, 29 Aug 2022 09:14:20 +0000
Message-ID: <188677.rc957076685@nixpkgs.nixlore.dev>
In-Reply-To: <188677.rc956780997@nixpkgs.nixlore.dev>
References: <188677@nixpkgs.nixlore.dev> <188677.rc956780997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188677#discussion_r957076685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brotab/default.nix b/pkgs/tools/misc/brotab/default.nix
> @@ -18,15 +18,17 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -    pytest
> -  ];
> -
> -  # test_integration.py requires Chrome browser session
> -  checkPhase = ''
> -    ${python.interpreter} -m unittest brotab/tests/test_{brotab,utils}.py
> +  patchPhase = ''
> +    substituteInPlace requirements/base.txt \

I am going to merge this PR with leaving this open because it is very common for python packages and accepted to do.
