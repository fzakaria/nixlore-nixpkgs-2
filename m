From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.parameterized: switch to pytestCheckHook
Date: Sun, 22 Jan 2023 17:36:24 +0000
Message-ID: <211974.rc1083511892@nixpkgs.nixlore.dev>
In-Reply-To: <211974.patch.1ca68ee7b5f6@nixpkgs.nixlore.dev>
References: <211974@nixpkgs.nixlore.dev> <211974.patch.1ca68ee7b5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211974#discussion_r1083511892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parameterized/default.nix b/pkgs/development/python-modules/parameterized/default.nix
> @@ -1,39 +1,50 @@
> [...]
>  
> -  pythonImportsCheck = [ "parameterized" ];
> +  disabledTests = [
> +    # Tests seem outdated
> +    "test_method"
> +    "test_with_docstring_0_value1"
> +    "test_with_docstring_1_v_l_"
> +    "testCamelCaseMethodC"

Tests work if you apply a patch from Fedora: https://github.com/NixOS/nixpkgs/commit/db43841fc56a5adff997e63a56c8150a1ca5afb1
