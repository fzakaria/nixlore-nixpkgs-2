From: "jsaladev" <jsaladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.matplotlib: Can't find a usable tk.tcl
Date: Tue, 30 May 2023 12:01:52 +0000
Message-ID: <234962.c1568312003@nixpkgs.nixlore.dev>
In-Reply-To: <234962@nixpkgs.nixlore.dev>
References: <234962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234962#issuecomment-1568312003
X-GitHub-Login: jsaladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a similar error when using tkinter with the nixos-23.05 channel using flakes.
1. Using this flake using devShell
```nix
{
  description = "A very basic flake";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-23.05";
  outputs = { self, nixpkgs }: 
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      pythonPackages = pkgs.python3Packages;
    in {
      devShells.x86_64-linux.default = pkgs.mkShell {
        buildInputs = [
	  pythonPackages.python
	  pythonPackages.tkinter
	];
      };
    };
}
```
2. `nix develop`
3.  ` python -c "import tkinter; tkinter.Tk()" `
```bash
[user@system:~]$ python -c "import tkinter; tkinter.Tk()" 
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/tkinter/__init__.py", line 2299, in __init__
    self.tk = _tkinter.create(screenName, baseName, className, interactive, wantobjects, useTk, sync, use)
_tkinter.TclError: Can't find a usable tk.tcl in the following directories: 
    /nix/store/ax09cbfj991hn856w1pmk68mxbf6lcfl-tcl-8.6.13/lib/tcl8.6/tk8.6 /nix/store/ax09cbfj991hn856w1pmk68mxbf6lcfl-tcl-8.6.13/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/tk8.6 /nix/store/lib/tk8.6 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/library



This probably means that tk wasn't installed properly.
```
```bash
[user@system:~]$ nix flake metadata
Resolved URL:  path:/tmp/tmp.1uoYrmkL5w
Locked URL:    path:/tmp/tmp.1uoYrmkL5w?lastModified=1685447429&narHash=sha256-g70zfe9lJfh2FfX0p8R8ZZy0H+pOPJ6aQBlU4sxtO+8=
Description:   A very basic flake
Path:          /nix/store/327nmdaiyz1hdgisc7j6x3bbjiyhvsxc-source
Last modified: 2023-05-30 13:50:29
Inputs:
└───nixpkgs: github:nixos/nixpkgs/0f7f5ca1cdec8dea85bb4fa60378258171d019ad
```
Seems like tkinter is breaking with 23.05
