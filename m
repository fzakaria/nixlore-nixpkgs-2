From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.behave: disable tests
Date: Tue, 11 May 2021 15:16:58 +0000
Message-ID: <122577.rc630273536@nixpkgs.nixlore.dev>
In-Reply-To: <122577.patch.e34fbefba356@nixpkgs.nixlore.dev>
References: <122577@nixpkgs.nixlore.dev> <122577.patch.e34fbefba356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122577#discussion_r630273536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
> @@ -16,7 +16,9 @@ buildPythonApplication rec {
>      sha256 = "1ssgixmqlg8sxsyalr83a1970njc2wg3zl8idsmxnsljwacv7qwv";
>    };
>  
> -  checkInputs = [ pytestCheckHook mock pathpy pyhamcrest pytest-html ];
> +  # checkInputs = [ pytestCheckHook mock pathpy pyhamcrest pytest-html ];
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "behave" ];
```
