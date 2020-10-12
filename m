From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich: init at 8.0.0
Date: Mon, 12 Oct 2020 02:49:12 +0000
Message-ID: <100273.rc503012269@nixpkgs.nixlore.dev>
In-Reply-To: <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev> <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273#discussion_r503012269
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchPypi, isPy27, typing-extensions, pygments, recommonmark, colorama }:
> +
> +buildPythonPackage rec {
> +  pname = "rich";
> +  version = "8.0.0";
> +  disabled = isPy27;

The difference is probably minimal, but `pythonOlder "3.6"` is probably more accurate? https://github.com/willmcgugan/rich/blob/master/pyproject.toml#L26
