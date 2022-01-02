From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyqtchart-5.15.3 not supported for interpreter python3.9 ? How can I fix it ?
Date: Sun, 02 Jan 2022 03:42:51 +0000
Message-ID: <153155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153155
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
with import <nixpkgs> {};
with pkgs.python3Packages;
with pkgs.libsForQt5.qt5;
buildPythonPackage rec {
  pname = "pyqtchart";
  version = qtcharts.version;
  src = /home/prehonor/Downloads/PyQtChart-5.15.3;
  format = "other";

  disabled = !isPy27;

  nativeBuildInputs = [ sip qtbase pkg-config qmake ];
  buildInputs = [ qtcharts ];
  propagatedBuildInputs = [ pyqt5 ];

  dontWrapQtApps = true;

  postPatch = ''
    substituteInPlace Python/configure.py \
      --replace \
      "target_config.py_module_dir" \
      "'$out/${python.sitePackages}'"
    substituteInPlace pyproject.toml \
      --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt5}/${python.sitePackages}/PyQt5/bindings\"]"
  '';


  postInstall = ''
    # Needed by pythonImportsCheck to find the module
    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
  '';

  # Checked using pythonImportsCheck
  doCheck = false;

  pythonImportsCheck = [ "PyQt5.Qsci" ];

  meta = with lib; {
    description = "PyQtChart is a set of Python bindings for The Qt Company’s Qt Charts library. The bindings sit on top of PyQt5 and are implemented as a single module";
    license = licenses.lgpl3Only;
    maintainers = with maintainers; [  Riverbank Computing ];
    homepage = "https://www.riverbankcomputing.com/software/pyqtchart/";
  };
}
```
```
nix-shell shell.nix. I got the error :
error: pyqtchart-5.15.3 not supported for interpreter python3.9
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153155
