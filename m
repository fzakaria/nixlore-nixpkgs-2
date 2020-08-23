From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.coloredlogs: disable tests on darwin
Date: Sun, 23 Aug 2020 06:55:28 +0000
Message-ID: <96037.rc475180954@nixpkgs.nixlore.dev>
In-Reply-To: <96037.patch.5cf8a80d2e29@nixpkgs.nixlore.dev>
References: <96037@nixpkgs.nixlore.dev> <96037.patch.5cf8a80d2e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96037#discussion_r475180954
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloredlogs/default.nix b/pkgs/development/python-modules/coloredlogs/default.nix
> @@ -20,13 +22,14 @@ buildPythonPackage rec {
> [...]
>      PATH=$PATH:$out/bin pytest . -k "not test_plain_text_output_format \
>                                       and not test_auto_install"
>    '';
> -  checkInputs = [ pytest mock utillinux ];
> +  checkInputs = [ pytest mock utillinux verboselogs capturer ];
>  
> -  propagatedBuildInputs = [ humanfriendly verboselogs capturer ];
> +  propagatedBuildInputs = [ humanfriendly ];

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
