From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 02 Oct 2023 08:10:01 +0000
Message-ID: <227869.rc1342391779@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.5f554d4cd41e@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.5f554d4cd41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1342391779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "periodiq";
> +  version = "0.12.1";
> +  format = "pyproject";
> +
> +  src = fetchFromGitLab {

```suggestion
{ lib
, buildPythonPackage
, pythonOlder
, fetchFromGitLab
, poetry-core
, dramatiq
, pendulum
, setuptools
, pytest-mock
, pytestCheckHook
}:

buildPythonPackage rec {
  pname = "periodiq";
  version = "0.12.1";
  format = "pyproject";
  
  disabled = pythonOlder "3.5";

  src = fetchFromGitLab {
```
