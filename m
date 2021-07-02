From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.parsedatetime: skip impure tests
Date: Fri, 02 Jul 2021 15:12:48 +0000
Message-ID: <128781.rc663084362@nixpkgs.nixlore.dev>
In-Reply-To: <128781.patch.862b82a6a696@nixpkgs.nixlore.dev>
References: <128781@nixpkgs.nixlore.dev> <128781.patch.862b82a6a696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128781#discussion_r663084362
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedatetime/default.nix b/pkgs/development/python-modules/parsedatetime/default.nix
> @@ -17,13 +16,22 @@ buildPythonPackage rec {
>      sha256 = "4cb368fbb18a0b7231f4d76119165451c8d2e35951455dfee97c62a87b04d455";
>    };
>  
> -  buildInputs = [ pytest pytestrunner ];
> +  checkInputs = [ pytestCheckHook ];
> +  pytestFlagsArray = [ "tests/" ];

```suggestion

  pytestFlagsArray = [ "tests/Test*.py" ];
```
