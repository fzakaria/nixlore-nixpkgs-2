From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfn-lint: future-proof tests for date impurity issues
Date: Fri, 01 Jan 2021 00:39:03 +0000
Message-ID: <108079.rc550712033@nixpkgs.nixlore.dev>
In-Reply-To: <108079.rc550699738@nixpkgs.nixlore.dev>
References: <108079@nixpkgs.nixlore.dev> <108079.rc550699738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108079#discussion_r550712033
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
> @@ -64,8 +65,14 @@ buildPythonPackage rec {
>      "cfnlint.transform"
>    ];
>  
> -  checkInputs = [ pytestCheckHook mock pydot ];

@tfmoraes: right, I know.

it seems like there are two possible routes to fix this package: one is to disable the currently failing tests. The other is to run the whole test suite under faketime in such a way that it’s immune to the “impure” influence of the clock.

I propose the `faketime` method, since I  think it will be more maintainable and robust. But if you all prefer the `disabledTests` route I’m happy to defer to your experience.
