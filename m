From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use Globally Defined Python Environment While Inside Qtile
Date: Tue, 10 Jun 2025 19:25:24 +0000
Message-ID: <186243.c2960362582@nixpkgs.nixlore.dev>
In-Reply-To: <186243@nixpkgs.nixlore.dev>
References: <186243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186243#issuecomment-2960362582
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did the trick for me
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      python3 = super.python3.override {
        packageOverrides = python-self: python-super: {
          qtile = python-super.qtile.overrideAttrs (oldAttrs: {
            dontWrapPythonPrograms = true;
            postFixup = ''
              wrapPythonPrograms
              # get rid of PATH magic after wrapper script
              mv $out/bin/.qtile-wrapped $out/bin/qtile
            '';
          });
        };
      };
    })
  ];
}
```

It broke type checking but I can live with that (edit: looks like it didn't work from the beginning)
```
% qtile check
Checking Qtile config at: /home/misuzu/.config/qtile/config.py
Checking if config is valid python...
mypy was not found in PATH. Please install it, add to PATH and try again.
stubtest was not found in PATH. Please install it, add to PATH and try again.
Missing dependencies. Skipping type checking.
```
