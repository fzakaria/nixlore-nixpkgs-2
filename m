From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyvips: init at 2.1.12
Date: Sun, 27 Sep 2020 01:39:11 +0000
Message-ID: <98866.r497042039@nixpkgs.nixlore.dev>
In-Reply-To: <98866@nixpkgs.nixlore.dev>
References: <98866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98866#pullrequestreview-497042039
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's how I would package this:

python-packages.nix
```nix
  pyvips = callPackage ../development/python-modules/pyvips {
    inherit (pkgs) glib pkg-config vips;
  };
```

pyvips/default.nix:
```nix
{ lib, buildPythonPackage, fetchPypi
, pytestrunner
, pytestCheckHook
, glib
, cffi
, pkgconfig
, pkg-config
, vips
}:

buildPythonPackage rec {
  pname = "pyvips";
  version = "2.1.12";

  src = fetchPypi {
    inherit pname version;
    sha256 = "0pg0dxhxgi2m7bb5bi5wpx9hgnbi8ws1bz6w2dldbhi52pizghl4";
  };

  nativeBuildInputs = [
    pkg-config # for pkg-config hook
    pkgconfig  # python package
    pytestrunner
  ];

  buildInputs = [
    glib
    vips
  ];

  propagatedBuildInputs = [ cffi ];

  # no tests in pypi tarball
  doCheck = false;
  checkInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "pyvips" ];

  meta = with lib; {
    description = "A python wrapper for libvips";
    homepage = "https://github.com/libvips/pyvips";
    license = licenses.mit;
    maintainers = with maintainers; [ ccellado ];
  };
}
```
