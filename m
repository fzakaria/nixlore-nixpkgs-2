From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Fri, 26 May 2023 12:52:37 +0000
Message-ID: <231548.rc1206735744@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.938bca634ea5@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.938bca634ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1206735744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
> @@ -28,11 +30,20 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    pythonImportsCheck = [ "hickle" ];
>  
> +  disabledTests = [
> +    # broken in 5.0.2 with recent NumPy
> +    # see https://github.com/telegraphic/hickle/issues/174
> +    "test_scalar_compression"

>       with pytest.raises(AttributeError,match = r"can't\s+set\s+attribute"):
E       AssertionError: Regex pattern did not match.
E        Regex: "can't\\s+set\\s+attribute"
E        Input: "property 'dtype' of 'Dataset' object has no setter"

/build/hickle-5.0.2/hickle/tests/test_01_hickle_helpers.py:153: AssertionError

```suggestion
    "test_scalar_compression"
    "test_H5NodeFilterProxy"
```
