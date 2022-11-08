From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] skytemple: 1.3.10 -> 1.4.7
Date: Tue, 08 Nov 2022 08:20:25 +0000
Message-ID: <200020.rc1016273692@nixpkgs.nixlore.dev>
In-Reply-To: <200020@nixpkgs.nixlore.dev>
References: <200020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200020#discussion_r1016273692
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
> @@ -62,7 +64,11 @@ buildPythonPackage rec {
> [...]
>      "gql-checker/tests/test_flake8_linter.py"
>      "gql-checker/tests/test_pylama_linter.py"
> -  ];
> +  ];*/
> +
> +  #For some reason, seemingly related to async, or maybe the network interface, checks does not work
> +
> +  doCheck = false;

The tests are passing on `master`. I guess that you branch is off as https://github.com/NixOS/nixpkgs/commit/e944d4fe3dea48360f3efa2ac9301438da0a3927 introduced adjustments to the check section.
