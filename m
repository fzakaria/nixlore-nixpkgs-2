From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.perfplot: 0.5.0 -> 0.8.4, fix build by packaging new dependencies
Date: Mon, 12 Oct 2020 17:13:28 +0000
Message-ID: <100168.rc503429357@nixpkgs.nixlore.dev>
In-Reply-To: <100168.rc502854555@nixpkgs.nixlore.dev>
References: <100168@nixpkgs.nixlore.dev> <100168.rc502854555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100168#discussion_r503429357
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dufte/default.nix b/pkgs/development/python-modules/dufte/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    matplotlib
> +    numpy
> +  ];

a lot of them do
```
[10:13:08] jon@nixos ~/projects/nixpkgs/pkgs/development/python-modules (backport-python-dask)
$ rg "then null"
enum34/default.nix
8:if pythonAtLeast "3.4" then null else buildPythonPackage rec {

ipaddress/default.nix
8:if (pythonAtLeast "3.3") then null else buildPythonPackage rec {

backports_shutil_get_terminal_size/default.nix
8:if !(pythonOlder "3.3") then null else buildPythonPackage {

cffi/default.nix
3:if isPyPy then null else buildPythonPackage rec {

functools32/default.nix
7:if isPy3k then null else buildPythonPackage rec {

backports_lzma/default.nix
10:if !(pythonOlder "3.3") then null else buildPythonPackage rec {
```
but it still causes failure for some https://github.com/NixOS/nixpkgs/pull/100017
