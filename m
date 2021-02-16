From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.tensorflow-bin_2 fails to install with the updated gast
Date: Tue, 16 Feb 2021 23:35:35 +0000
Message-ID: <108614.c780187263@nixpkgs.nixlore.dev>
In-Reply-To: <108614@nixpkgs.nixlore.dev>
References: <108614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108614#issuecomment-780187263
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This compiles
```
let
  pkgs = import <nixpkgs> {};

  python-overrides = self: super:
    {
      tensorflow-bin = super.tensorflow-bin.overridePythonAttrs (
        old: {
          preConfigure = ''
            unset SOURCE_DATE_EPOCH

            # Make sure that dist and the wheel file are writable.
            chmod u+rwx -R ./dist

            pushd dist

            # Unpack the wheel file.
            wheel unpack --dest unpacked ./*.whl

            # Tensorflow has a hard dependency on gast==0.2.2, but nixpkgs version is gast==0.4.0.
            substituteInPlace ./unpacked/tensorflow*/tensorflow_core/tools/pip_package/setup.py --replace "gast == 0.2.2" "gast == 0.4.0"
            substituteInPlace ./unpacked/tensorflow*/tensorflow_*.dist-info/METADATA --replace "gast (==0.2.2)" "gast (==0.4.0)"
            
            substituteInPlace ./unpacked/tensorflow*/tensorflow_core/tools/pip_package/setup.py --replace "scipy == 1.4.1" "scipy == 1.6.0"
            substituteInPlace ./unpacked/tensorflow*/tensorflow_*.dist-info/METADATA --replace "scipy (==1.4.1)" "scipy (==1.6.0)"
            
            substituteInPlace ./unpacked/tensorflow*/tensorflow_core/tools/pip_package/setup.py --replace "tensorflow_estimator >= 2.1.0rc0, < 2.2.0" "tensorflow_estimator == 2.4.0"
            substituteInPlace ./unpacked/tensorflow*/tensorflow_*.dist-info/METADATA --replace "tensorflow-estimator (<2.2.0,>=2.1.0rc0)" "tensorflow-estimator (==2.4.0)"
            
            substituteInPlace ./unpacked/tensorflow*/tensorflow_core/tools/pip_package/setup.py --replace "tensorboard >= 2.1.0, < 2.2.0" "tensorboard == 2.4.0"
            substituteInPlace ./unpacked/tensorflow*/tensorflow_*.dist-info/METADATA --replace "tensorboard (<2.2.0,>=2.1.0)" "tensorboard (==2.4.0)"

            # Pack the wheel file back up.
            wheel pack ./unpacked/tensorflow*

            popd
          '';
        }
      );
    };
in
pkgs.mkShell {
  buildInputs = [
    ((pkgs.python37.override { packageOverrides = python-overrides; }).withPackages (ps: [ ps.tensorflow-bin ]))
  ];
}
```
i'll test it, any feedback appreciated
