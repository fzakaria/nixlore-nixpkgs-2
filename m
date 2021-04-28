From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.fbtftp: init at 0.4
Date: Wed, 28 Apr 2021 20:54:24 +0000
Message-ID: <120871.rc622535666@nixpkgs.nixlore.dev>
In-Reply-To: <120871.patch.cc448f6a0ce6@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev> <120871.patch.cc448f6a0ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871#discussion_r622535666
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbtftp/default.nix b/pkgs/development/python-modules/fbtftp/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  doCheck = false;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0qbfwk2qbbv8z0mf3hyykkp32lisv7g64w26ki7rf8nifj2lgnn6";
> +  };
> +

more standard layout
```suggestion
{ lib, buildPythonPackage, fetchPypi }:

buildPythonPackage rec {
  pname = "fbtftp";
  version = "0.4";

  src = fetchPypi {
    inherit pname version;
    sha256 = "0qbfwk2qbbv8z0mf3hyykkp32lisv7g64w26ki7rf8nifj2lgnn6";
  };

  doCheck = false;
```
