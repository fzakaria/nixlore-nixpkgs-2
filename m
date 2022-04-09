From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling Python `libgpiod` for Raspberry Pi fails
Date: Sat, 09 Apr 2022 13:22:57 +0000
Message-ID: <166049.c1094018419@nixpkgs.nixlore.dev>
In-Reply-To: <166049@nixpkgs.nixlore.dev>
References: <166049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166049#issuecomment-1094018419
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the import was, that the PYTHONPATH wasn't modified. import works now.

the current quick fix looks like this

```
    (python3.withPackages(ps: with ps;[
      toPythonModule ((pkgs.libgpiod.override {
        enablePython = true;
        python3 = python;
      }).overrideAttrs
      (oldAttrs: {
        pname = "${python.libPrefix}-libgpiod";

        nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ python3 ];

        postInstall = ''
          ${oldAttrs.postInstall or ""}
          # for pythonImportsCheck
          export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
        '';

        pythonImportsCheck = [ "gpiod" ];
      }))
    ]))
```
