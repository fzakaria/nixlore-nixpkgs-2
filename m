From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamllint: 1.25.0 -> 1.26.0
Date: Fri, 02 Apr 2021 10:24:39 +0000
Message-ID: <118304.rc606177105@nixpkgs.nixlore.dev>
In-Reply-To: <118304.rc606169544@nixpkgs.nixlore.dev>
References: <118304@nixpkgs.nixlore.dev> <118304.rc606169544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118304#discussion_r606177105
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
> @@ -27,8 +27,8 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTests = [
> -    # Test failure could be related to https://github.com/adrienverge/yamllint/issues/334
> -    "test_find_files_recursively"
> +    "test_cli"
> +    "test_key_ordering"

For me, `test_find_files_recursively` is still the failing test. It fails because `/build` sorts before `/etc`: https://github.com/adrienverge/yamllint/blob/v1.26.0/tests/test_cli.py#L152-L158
Please file an upstream issue about that.
