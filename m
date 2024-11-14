From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulse Secure Connect VPN client (aka Ivanti Secure Access Client)
Date: Thu, 14 Nov 2024 00:24:17 +0000
Message-ID: <193434.c2475094827@nixpkgs.nixlore.dev>
In-Reply-To: <193434@nixpkgs.nixlore.dev>
References: <193434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193434#issuecomment-2475094827
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmadisetti

> is this a misconfiguration I wonder?

Shhh, I really don't want them to patch it if it is (:D) It's so convenient to just ProxyJump in.

I'm not a Nix expert but someone suggested this on a Discourse thread and I see it in my dotfiles (though I haven't used it in a long while), so:
```
{
  pkgs,
  lib,
  ...
}: let
  pulse-cookie = pkgs.python3.pkgs.buildPythonApplication rec {
    pname = "pulse-cookie";
    version = "1.0";

    src = pkgs.fetchPypi {
      inherit pname version;
      sha256 = "sha256-ZURSXfChq2k8ktKO6nc6AuVaAMS3eOcFkiKahpq4ebU=";
    };

    propagatedBuildInputs = [
      pkgs.python3.pkgs.pyqt6
      pkgs.python3.pkgs.pyqt6-webengine
      pkgs.python3.pkgs.setuptools
      pkgs.python3.pkgs.setuptools_scm
    ];

    preBuild = ''
      cat > setup.py << EOF
      from setuptools import setup

      # with open('requirements.txt') as f:
      #     install_requires = f.read().splitlines()

      setup(
        name='pulse-cookie',
        packages=['pulse_cookie'],
        package_dir={"": 'src'},
        version='1.0',
        author='Raj Magesh Gauthaman',
        description='wrapper around openconnect allowing user to log in through a webkit window for mfa',
        install_requires=[
          'PyQt6-WebEngine',
        ],
        entry_points={
          'console_scripts': ['get-pulse-cookie=pulse_cookie._cli:main']
        },
      )
      EOF
    '';

    meta = with lib; {
      homepage = "https://pypi.org/project/pulse-cookie/";
      description = "wrapper around openconnect allowing user to log in through a webkit window for mfa";
      license = licenses.gpl3;
    };
  };
  start-pulse-vpn = pkgs.writeShellScriptBin "start-pulse-vpn" ''
    HOST=https://vpn.jh.edu/Linux
    DSID=$(${pulse-cookie}/bin/get-pulse-cookie -n DSID $HOST)
    sudo ${pkgs.openconnect}/bin/openconnect --protocol nc -C DSID=$DSID $HOST
  '';
in {
  environment.systemPackages = with pkgs; [
    openconnect
    start-pulse-vpn
    qt6.qtwebengine
    qt6.qtwayland
  ];
}
```
