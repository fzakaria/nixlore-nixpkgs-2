From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llm: init at version 0.8
Date: Wed, 25 Oct 2023 14:04:40 +0000
Message-ID: <239048.c1779358493@nixpkgs.nixlore.dev>
In-Reply-To: <239048@nixpkgs.nixlore.dev>
References: <239048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239048#issuecomment-1779358493
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on adding support to [`llm`](https://github.com/simonw/llm) on my own flake.

The latest version of the code (with support to version `0.11`):
```nix
{
  lib,
  python3Packages,
  fetchPypi,
  fetchFromGitHub,
}: let
  sqlite-utils = python3Packages.buildPythonApplication rec {
    pname = "sqlite-utils";
    version = "3.35.1";

    src = fetchPypi {
      inherit pname version;
      hash = "sha256-4PA+aXawW9t6XFZFSXGg6YD8Ftv9NRK7073KxPDkNw4=";
    };

    doCheck = false;

    propagatedBuildInputs = [
      click-default-group
      sqlite-fts4
      python3Packages.python-dateutil
      python3Packages.pluggy
      python3Packages.tabulate
    ];
  };

  sqlite-fts4 = python3Packages.buildPythonApplication rec {
    pname = "sqlite-fts4";
    version = "1.0.3";

    src = fetchPypi {
      inherit pname version;
      hash = "sha256-eLBe6vZoDp2+2Jhr3gEenAhqBssMkxs899qUwhTokww=";
    };

    doCheck = false;
  };

  click-default-group = python3Packages.buildPythonApplication rec {
    pname = "click-default-group";
    version = "1.2.4";
    format = "flit";

    src = fetchFromGitHub {
      owner = "click-contrib";
      repo = "click-default-group";
      rev = "v${version}";
      sha256 = "sha256-9Vk4LdgLDAWG2YCQPLKR6PIVnULmpOoe7RtS8DgWARo=";
    };

    propagatedBuildInputs = [python3Packages.click];
  };

  sqlite-migrate = python3Packages.buildPythonPackage rec {
    pname = "sqlite-migrate";
    version = "0.1a2";
    format = "pyproject";

    src = fetchPypi {
      inherit pname version;
      sha256 = "sha256-wztAqe3TW0SQ4JX1XPWeA4KNJci5c3fNih97cmlPwRE=";
    };

    nativeBuildInputs = with python3Packages; [setuptools];

    propagatedBuildInputs = [
      sqlite-utils
    ];
  };

  python-ulid = python3Packages.buildPythonApplication rec {
    pname = "python-ulid";
    version = "1.1.0";

    src = fetchPypi {
      inherit pname version;
      sha256 = "sha256-X7XkqR24ypPok4phM2Cz3vKZtg1B+Ecnmow5ybLpxl4=";
    };

    propagatedBuildInputs = [
      python3Packages.setuptools
      python3Packages.pytest
      python3Packages.freezegun
    ];

    preBuild = ''
      cat > setup.py << EOF
      from setuptools import setup
      if __name__ == "__main__":
        setup()
      EOF
    '';
  };

  llm = python3Packages.buildPythonApplication rec {
    pname = "llm";
    version = "0.11";

    src = fetchFromGitHub {
      owner = "simonw";
      repo = pname;
      rev = "refs/tags/${version}";
      hash = "sha256-eIoG92YczxvFEZW1/QElz67iDWGc9IA1i5VwLYXELmQ=";
    };

    propagatedBuildInputs = with python3Packages; [
      click-default-group
      openai
      pip
      pluggy
      pydantic
      pyyaml
      sqlite-migrate
      sqlite-utils
      python-ulid
    ];

    doCheck = false;

    meta = with lib; {
      homepage = "https://github.com/simonw/llm";
      description = "Access large language models from the command-line";
      license = licenses.asl20;
    };
  };
in
  llm
```
From a cursory glance, I see `python-ulid` support has been added to nixpkgs [in this commit](https://github.com/NixOS/nixpkgs/commit/21aa8c0b7e254340afb5cae96c3ec66704bb780f).

Bear in mind, ideally, support should add support as well to the plugins.

**EDIT**: [I also noticed there's also an ongoing request as well](https://github.com/NixOS/nixpkgs/issues/255320).
