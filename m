From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.python310Packages.ifcopenshell: Out-of-date 210410 -> Latest Version.
Date: Tue, 13 Sep 2022 10:03:31 +0000
Message-ID: <188049.c1245185018@nixpkgs.nixlore.dev>
In-Reply-To: <188049@nixpkgs.nixlore.dev>
References: <188049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188049#issuecomment-1245185018
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the above builds worked fine.
I switched to Pypi.
In wsl(nixos) and nix-darwin, even without changing the directory, it was imported well.
However, to import on NixOS linux,
You have to move to /nix/store/blahblah-system-path/lib/python3.10/site-packages or the built ifcopenshell-python nix-store directory to import it.

Explicitly specifying PYTHONPATH did not help.
I don't know why, but the day will come when nixos will solve it? thank you

                ifcopenshell-python = with python310Packages; buildPythonPackage rec {
                  pname = "ifcopenshell-python";
                  version = "0.7.0-220912";
                  format = "wheel";
                  disabled = pythonOlder "3.9";
                  src = fetchPypi ({
                    pname = "ifcopenshell_python";
                    inherit version format;
                    dist = "py310";
                    python = "py310";
                  } // (if stdenv.isDarwin then {
                    platform = "macosx_10_15_x86_64";
                    sha256 = "sha256-JTaZtWtn5B3OSgZ+8tZjqhSK/3MNDY8uTkKQivqW0J8=";
                  } else {
                    platform = "manylinux1_x86_64";
                    sha256 = "sha256-PORLVjZXDa4JsCUaGQmMC4DtcuW1t3ZMCiHFg+3g92w=";
                  }));
                  nativeBuildInputs = if stdenv.isDarwin then [] else [
                    pam gcc wrapGAppsHook
                    stdenv.cc.cc.lib autoPatchelfHook glibc
                  ];
                  buildInputs = nativeBuildInputs;
                  pythonImportsCheck = [ "ifcopenshell" ];                  
                };
