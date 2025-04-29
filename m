From: "benedikt-weyer" <benedikt-weyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Tue, 29 Apr 2025 22:38:53 +0000
Message-ID: <238990.c2840390721@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-2840390721
X-GitHub-Login: benedikt-weyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @andreivolt ! That was exactly what I was looking for. I modified your version a bit and it's a bit more minimalistic and works with python 3.13:

``` nix
# Import nixpkgs from the unstable channel
{ pkgs ? import (fetchTarball "https://github.com/nixos/nixpkgs/archive/nixos-unstable.tar.gz") {} }:

let
  # Define a Python 3.13 environment with Tkinter support
  pythonWithTk = pkgs.python313.withPackages (ps: with ps; [
    pip
    tkinter
  ]);
in
pkgs.mkShell {
  # Specify the packages needed in the development environment
  buildInputs = with pkgs; [
    pythonWithTk
    tcl
    tk
  ];

  # Shell initialization script
  shellHook = ''
    export VENV_DIR="$PWD/.venv"

    # create the virtual environment if it doesn't exist
    if [ ! -d "$VENV_DIR" ]; then
      ${pythonWithTk}/bin/python -m venv $VENV_DIR
    fi

    # Activate the virtual environment
    source $VENV_DIR/bin/activate


    # Set up Python and Tcl/Tk paths
    export PYTHONPATH="${pythonWithTk}/lib/python3.13/site-packages:$PYTHONPATH"
    export TCL_LIBRARY="${pkgs.tcl}/lib/tcl${pkgs.tcl.version}"
    export TK_LIBRARY="${pkgs.tk}/lib/tk${pkgs.tk.version}"


    # Install dependencies if requirements.txt exists
    if [ -f requirements.txt ]; then
      pip install -r requirements.txt
    fi


    # Display Python version for verification
    PYTHON_VERSION=$(python --version)
    echo ""
    echo -e "\033[1;32mWelcome to your development environment!\033[0m Running: (\033[1;34m$PYTHON_VERSION\033[0m)"
    '';
  }
```
Maybe usefull or helpfull for someone
