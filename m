From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotab: 1.3.0 -> 1.4.2
Date: Sun, 28 Aug 2022 20:58:07 +0000
Message-ID: <188677.rc956780997@nixpkgs.nixlore.dev>
In-Reply-To: <188677.patch.1bfbba73a9f6@nixpkgs.nixlore.dev>
References: <188677@nixpkgs.nixlore.dev> <188677.patch.1bfbba73a9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188677#discussion_r956780997
X-GitHub-Login: doronbehar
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

Could we ask upstream about why they pin the dependencies?
