From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Thu, 28 Sep 2023 06:07:39 +0000
Message-ID: <251333.rc1339576095@nixpkgs.nixlore.dev>
In-Reply-To: <251333.patch.d3839c9a2dd1@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev> <251333.patch.d3839c9a2dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#discussion_r1339576095
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "fasm";
> +  version = "0.0.2.post100";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {

According to https://pypi.org/project/fasm/0.0.2.post100/#files it doesn't have a source distribution on PyPI. `fetchFromGitHub` should be used instead of `fetchPypi`
