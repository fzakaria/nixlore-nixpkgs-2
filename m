From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llm (the Simon Willison one)
Date: Wed, 11 Oct 2023 14:45:53 +0000
Message-ID: <255320.c1757850001@nixpkgs.nixlore.dev>
In-Reply-To: <255320@nixpkgs.nixlore.dev>
References: <255320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255320#issuecomment-1757850001
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote some derivations which work for me but I'm sure aren't up to nixpkgs standards, not least because it bundles the imports for the two missing modules.  I haven't got time to do much more with these, but perhaps they might be of use?

```nix
# llm/default.nix
{
  lib,
  python3Packages,
  fetchPypi,
  fetchFromGitHub,
  ...
}:

let
  
  sqlite-migrate = python3Packages.buildPythonPackage rec {
    pname = "sqlite-migrate";
    version = "0.1a2";
    format = "pyproject";
    
    src = python3Packages.fetchPypi {
      inherit pname version;
      sha256 = "sha256-wztAqe3TW0SQ4JX1XPWeA4KNJci5c3fNih97cmlPwRE=";
    };
    propagatedBuildInputs = [sqlite-utils]++(with python3Packages; [
      setuptools
    ]);
    doCheck = false;
    pythonImportsCheck = [ "sqlite_migrate" ];
  };
  
  click-default-group = python3Packages.buildPythonPackage rec {
    pname = "click-default-group";
    version = "1.2.4";
    format = "pyproject";

    # No tests in Pypi tarball
    src = fetchFromGitHub {
      owner = "click-contrib";
      repo = "click-default-group";
      rev = "v${version}";
      sha256 = "sha256-9Vk4LdgLDAWG2YCQPLKR6PIVnULmpOoe7RtS8DgWARo=";
    };
    propagatedBuildInputs = with python3Packages; [
      setuptools flit-core click pyyaml 
    ];
    doCheck = false;
  };
  
  sqlite-utils = python3Packages.buildPythonPackage rec {
    pname = "sqlite-utils";
    version = "3.35.1";
    format = "setuptools";

    #disabled = pythonOlder "3.7";

    src = python3Packages.fetchPypi {
      inherit pname version;
      hash = "sha256-4PA+aXawW9t6XFZFSXGg6YD8Ftv9NRK7073KxPDkNw4=";
    };

    postPatch = ''
    substituteInPlace setup.py \
      --replace "click-default-group-wheel" "click-default-group"
        '';

    propagatedBuildInputs = [click-default-group]++(with python3Packages; [
      click
      python-dateutil
      sqlite-fts4
      tabulate
      pluggy
    ]);
    doCheck = false;
    pythonImportsCheck = [ "sqlite_utils" ];
  };

  ulid = python3Packages.buildPythonPackage rec {
    pname = "python-ulid";
    version = "1.1.0";
    format = "pyproject";
    
    src = python3Packages.fetchPypi {
      inherit pname version;
      sha256 = "sha256-X7XkqR24ypPok4phM2Cz3vKZtg1B+Ecnmow5ybLpxl4=";
    };
    propagatedBuildInputs = [sqlite-utils]++(with python3Packages; [
      setuptools
    ]);
    pythonImportsCheck = [ "ulid" ];
  };

in python3Packages.buildPythonPackage rec {
  pname = "llm";
  version = "0.11";
    
  src = python3Packages.fetchPypi {
    inherit pname version;
    sha256 = "sha256-/AnIvVPNQXgHxwzCsk9cGsCRX0WAhDSglUamLB7fNv0=";
  };
  
  propagatedBuildInputs = [
    click-default-group
    sqlite-utils
    sqlite-migrate
    ulid
  ]++(with python3Packages; [
    click
    pydantic
    pluggy
    openai
  ]);

  pythonImportsCheck = [ "llm" ];
  
  meta = with lib; {
  };
}
```

```nix
# llm-clip/default.nix
{
  lib,
  python3Packages,
  fetchPypi,
  callPackage,
  ...
}:

let llm = callPackage ../llm {};
in
python3Packages.buildPythonPackage rec {
  pname = "llm-clip";
  version = "0.1";
  format = "pyproject";
  
  src = python3Packages.fetchPypi {
    inherit pname version;
    sha256 = "sha256-/Nfv5xpVFwtTDDDb9AiNivgMclYtyF29bsSDJFJdu34=";
  };

  propagatedBuildInputs = [ llm ]++(with python3Packages; [
    sentence-transformers
  ]);
  doCheck = false;

  pythonImportsCheck = [ "llm_clip" ];

  meta = with lib; {
  };
}
```

```nix
# llm-cluster/default.nix
{
  lib,
  python3Packages,
  fetchPypi,
  callPackage,
  ...
}:

let llm = callPackage ../llm {};
in
python3Packages.buildPythonPackage rec {
  pname = "llm-cluster";
  version = "0.2";
  format = "pyproject";
  
  src = python3Packages.fetchPypi {
    inherit pname version;
    sha256 = "sha256-nnnbC9P3/rP3Ov2sHK9ZR9pfsvQ7387TZUnMNJ0mvCg=";
  };

  propagatedBuildInputs = [ llm ]++(with python3Packages; [
    setuptools scikit-learn click
  ]);
  doCheck = false;

  pythonImportsCheck = [ "llm_cluster" ];

  meta = with lib; {
  };
}

```
