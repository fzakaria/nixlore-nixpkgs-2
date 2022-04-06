From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyside2: ERROR: Could not find a version that satisfies the requirement pyside2
Date: Wed, 06 Apr 2022 00:58:48 +0000
Message-ID: <167452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167452
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip cannot find pyside2

* low priority (few packages depend on pyside2)
* easy to fix (but compiling may take a while)

### Steps To Reproduce

build `PySimpleGUIQt` which depends on `pyside2`
```nix
{ lib
, buildPythonPackage
, fetchPypi
, python
, pyside2
}:

buildPythonPackage rec {
  pname = "PySimpleGUIQt";
  version = "0.35.0";
  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-LBjqJhVUI1os2u525hbQrcFIUB6Jv0ESp5jyppvzyLU=";
  };
  pythonImportsCheck = [ "PySimpleGUIQt" ];
  propagatedBuildInputs = [
    pyside2
    # FIXME
    # ERROR: Could not find a version that satisfies the requirement pyside2 (from pysimpleguiqt) (from versions: none)
  ];
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} -m unittest
    runHook postCheck
  '';
  meta = with lib; {
    homepage = "https://github.com/PySimpleGUI/PySimpleGUI";
    description = "Python GUIs for Humans. Qt backend";
    license = licenses.lgpl3Plus;
  };
}
```
### Expected behavior

pip should find pyside2

### Possible solution

we had the same problem with pyside6 in https://github.com/NixOS/nixpkgs/pull/141883#discussion_r800094696

working nix file for pyside6 https://github.com/milahu/nixpkgs/blob/qt-6-init/pkgs/development/python-modules/pyside6/default.nix#L68
working pkgbuild file for pyside6 https://github.com/archlinux/svntogit-packages/blob/e1fe2063534324b8d978bb3a5e0b687f6e07f8ea/trunk/PKGBUILD#L34

broken nix file for pyside2 https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyside2/default.nix

### Notify maintainers

@gebner

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167452
