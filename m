From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kinparse: init at unstable-2019-12-18
Date: Tue, 11 Aug 2020 03:44:39 +0000
Message-ID: <95120.rc468308993@nixpkgs.nixlore.dev>
In-Reply-To: <95120.patch.661b169fe5ec@nixpkgs.nixlore.dev>
References: <95120@nixpkgs.nixlore.dev> <95120.patch.661b169fe5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95120#discussion_r468308993
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kinparse/default.nix b/pkgs/development/python-modules/kinparse/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +
> +python3Packages.buildPythonPackage {

when adding packages to `python-modules`, the interpreter is parameterized for you, so you should only bring in python packages, and not an interpreter-specific version. This will also cause issues if you want to do somethin like `python37Packages.kinparse`, and the all the dependencies are from python38
```suggestion
buildPythonPackage {
```
