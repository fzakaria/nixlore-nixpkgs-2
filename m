From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Mon, 16 Jan 2023 22:42:26 +0000
Message-ID: <205364.rc1071614420@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1071603720@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1071603720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1071614420
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-mHNuV3yIuFL2cixDOr+//+/b9iD2fN82cfLzZkegxKc=";
> +  };
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  doCheck = true;

I've opened #211155 to fix that dep. Once that lands, the catppuccin python package can build directly from source and run tests like this:

```nix
{ lib
, buildPythonPackage
, fetchFromGitHub
, poetry-core
, poetry-dynamic-versioning
, pygments
, pytestCheckHook
}:

buildPythonPackage rec {
  pname = "catppuccin";
  version = "1.1.1";

  format = "pyproject";

  src = fetchFromGitHub {
    owner = "catppuccin";
    repo = "python";
    rev = "v${version}";
    hash = "sha256-22zjM1aMCxtgSkGkH3fjfVACCs2Hh9M56zmIUXKJ+a4=";
  };

  nativeBuildInputs = [
    poetry-core
  ];

  propagatedBuildInputs = [
    poetry-dynamic-versioning
    pygments
  ];

  checkInputs = [ pytestCheckHook ];
  pythonImportsCheck = [ "catppuccin" ];

  POETRY_DYNAMIC_VERSIONING_BYPASS = version;

  meta = with lib; {
    description = "Soothing pastel theme for Python";
    homepage = "https://github.com/catppuccin/python";
    maintainers = with maintainers; [ fufexan ];
    license = licenses.mit;
  };
}
```
