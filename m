From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.translatepy: 2.2 -> 2.3
Date: Tue, 05 Apr 2022 21:07:14 +0000
Message-ID: <167158.rc843262359@nixpkgs.nixlore.dev>
In-Reply-To: <167158.patch.34829cd77c0e@nixpkgs.nixlore.dev>
References: <167158@nixpkgs.nixlore.dev> <167158.patch.34829cd77c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167158#discussion_r843262359
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safeio/default.nix b/pkgs/development/python-modules/safeio/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, fetchpatch }:
> +
> +buildPythonPackage rec {
> +  pname = "safeio";
> +  version = "1.2";

I suggest to disable new modules on all Python releases which are EOL because the changes are high that nobody tests if the module is working. 

```suggestion
  version = "1.2";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
