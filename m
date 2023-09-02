From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.restinstance: init at 1.3.0
Date: Sat, 02 Sep 2023 07:32:10 +0000
Message-ID: <252734.rc1313769058@nixpkgs.nixlore.dev>
In-Reply-To: <252734.patch.f5195c0effb1@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev> <252734.patch.f5195c0effb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734#discussion_r1313769058
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "restinstance";
> +  version = "1.3.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";

`pythonOlder` needs to be mentioned as input.

```bash
       error: undefined variable 'pythonOlder'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/pkgs/development/python-modules/restinstance/default.nix:13:14:

           12|
           13|   disabled = pythonOlder "3.7";
             |              ^
           14|
```
