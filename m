From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: fix Python bindings
Date: Sun, 06 Aug 2023 02:41:40 +0000
Message-ID: <247435.c1666686224@nixpkgs.nixlore.dev>
In-Reply-To: <247435@nixpkgs.nixlore.dev>
References: <247435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247435#issuecomment-1666686224
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so ... I made mine work like this:

```nix
{ lib, pkgs, buildPythonPackage, fetchPypi }:
buildPythonPackage rec {
  pname = "libgpiod";
  version = "2.0.1";
  format = "other"; #"setuptools";
  # src = ./libgpiod;
  src = fetchPypi {
    inherit pname version;
    hash = "sha256-tu2lU1YWCo5zkG49SOlZ74EpZ4fXZJdbEPJX6WYGaOk=";
  };

  buildInputs = [ pkgs.kmod pkgs.ncurses (pkgs.python3.withPackages(ps: with ps; [setuptools])) ];
  nativeBuildInputs = [
    pkgs.autoconf-archive
    pkgs.pkg-config
    pkgs.autoreconfHook
  ];

  configureFlags = [
    "--enable-tools=yes"
    "--enable-bindings-cxx"
    "--prefix=${placeholder "out"}"
    "--enable-bindings-python"
  ];

  postInstall = ''
    pyver=${pkgs.python3.sourceVersion.major}.${pkgs.python3.sourceVersion.minor}
    sitepkgs=$out/${pkgs.python3.sitePackages}
    pypath=$sitepkgs/gpiod-2.0.0-py$pyver-linux-aarch64.egg/gpiod
    export PYTHONPATH="$PYTHONPATH:$sitepkgs"
    mv $pypath $sitepkgs
  '';
  enableParallelBuilding = true;
  pythonImportsCheck = ["gpiod"];
  meta = with lib; {
    description = "C library and tools for interacting with the linux GPIO character device";
    longDescription = ''
      Since linux 4.8 the GPIO sysfs interface is deprecated. User space should use
      the character device instead. This library encapsulates the ioctl calls and
      data structures behind a straightforward API.
    '';
    homepage = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/about/";
    license = licenses.lgpl2;
    maintainers = [ maintainers.expipiplus1 ];
    platforms = platforms.linux;
  };
}
```
