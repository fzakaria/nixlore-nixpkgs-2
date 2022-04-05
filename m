From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recordlinkage: init at 0.14
Date: Tue, 05 Apr 2022 20:00:18 +0000
Message-ID: <167081.rc843210309@nixpkgs.nixlore.dev>
In-Reply-To: <167081.patch.239d8f14ad58@nixpkgs.nixlore.dev>
References: <167081@nixpkgs.nixlore.dev> <167081.patch.239d8f14ad58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167081#discussion_r843210309
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recordlinkage/default.nix b/pkgs/development/python-modules/recordlinkage/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, buildPythonPackage, jellyfish, numpy, pandas, scipy, scikit-learn, joblib
> +, networkx, bottleneck, numexpr, pyarrow, pytest, fetchPypi }:
> +buildPythonPackage rec {
> +  pname = "recordlinkage";
> +  version = "0.14";
> +

Only [Python > 3.5](https://github.com/J535D165/recordlinkage/blob/master/setup.py#L48) is supported. I suggest to even go a step further and set it to 3.7 as everything older is EOL. 

```suggestion
  version = "0.14";

  disabled = pythonOlder "3.7";
```
