From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Fri, 25 Aug 2023 09:29:30 +0000
Message-ID: <251333.rc1305426078@nixpkgs.nixlore.dev>
In-Reply-To: <251333.patch.d3839c9a2dd1@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev> <251333.patch.d3839c9a2dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#discussion_r1305426078
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "fasm";
> +  version = "0.0.2.post100";

```suggestion
  version = "0.0.2.post100";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```

The chance is very small that somebody will test the package on Python releases which are EOL.
