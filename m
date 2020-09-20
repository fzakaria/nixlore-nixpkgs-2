From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.parse: 1.16.0 -> 1.18.0, python-docx: run behave tests
Date: Sun, 20 Sep 2020 18:40:08 +0000
Message-ID: <97737.rc491720618@nixpkgs.nixlore.dev>
In-Reply-To: <97737.patch.b6d783c972fa@nixpkgs.nixlore.dev>
References: <97737@nixpkgs.nixlore.dev> <97737.patch.b6d783c972fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97737#discussion_r491720618
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
> @@ -16,22 +16,22 @@ buildPythonApplication rec {
>      sha256 = "1ssgixmqlg8sxsyalr83a1970njc2wg3zl8idsmxnsljwacv7qwv";
>    };
>  
> -  checkInputs = [ mock pathpy pyhamcrest pytest pytest-html ];
> +  checkInputs = [ mock pathpy pyhamcrest pytest pytest-html pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook mock pathpy pyhamcrest pytest-html ];
```
``pytest`` is redundant with ``pytestCheckHook``. Personal preference is to put ``pytestCheckHook`` first b/c it's the test runner.
