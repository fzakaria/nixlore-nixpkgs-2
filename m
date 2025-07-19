From: "ironhak" <ironhak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: beeware
Date: Sat, 19 Jul 2025 09:05:05 +0000
Message-ID: <157525.c3092196099@nixpkgs.nixlore.dev>
In-Reply-To: <157525@nixpkgs.nixlore.dev>
References: <157525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157525#issuecomment-3092196099
X-GitHub-Login: ironhak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no one?

I'm using this shell.nix file to run it:
```
ith import <nixpkgs> { };

mkShell {
  name    = "impurePythonEnv";
  venvDir = "./.venv";

  buildInputs = [
    libcanberra-gtk3
    gtk3
    cairo
    gobject-introspection
    pkg-config
    fontconfig
    gcc

    (with python312Packages; [
      numpy
      pandas
      venvShellHook
      plotly
      setuptools
      cmake
      python-fontconfig
    ])
  ];

  postVenvCreation = ''
    unset SOURCE_DATE_EPOCH
  '';

  postShellHook = ''
    unset SOURCE_DATE_EPOCH
    pip install --upgrade pip
    pip install briefcase
    clear
  '';
}
```
All needed libs are listed [here](https://docs.beeware.org/en/latest/tutorial/tutorial-0.html). The problem is that when I run `briefcase dev` I get this error: `OSError: libfontconfig.so.1: cannot open shared object file: No such file or directory`.

From here I don't know how to proceed.
