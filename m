From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkcut: does not work as inkscape extension
Date: Fri, 29 Jul 2022 09:36:33 +0000
Message-ID: <183619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183619
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using inkcut as an inkscape extension, it cannot 'open current document'
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    (pkgs.inkscape-with-extensions.override {
      inkscapeExtensions = [
        pkgs.inkscape-extensions.inkcut
      ];
    })
  ];
}
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. open inkscape with the inkcut extension as above
2. add some objects
3. hit 'Extensions'->'Inkcut'->'Open current document'

Nothing happens, and the console says:
```
** (org.inkscape.Inkscape:1001402): WARNING **: 11:34:15.279: Failed to find resource file 'inkex.py'. Looked in:
	/home/aengelen/.config/inkscape/extensions/inkex.py
	/nix/store/yyai76gkq2z9gk5pq76mwf4pmgjjwlwx-inkscape-with-extensions-1.2.1/share/inkscape/extensions/inkex.py
```
### Expected behavior

Open the image in inkcut

### Additional context

Indeed inkex.py seems to have disappeared from the inkscape extensions folder, it is now a directory of its own. Possibly needs an upstream fix in inkcut.

Seems to be broken since c1e680f8da4

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9, NixOS, 22.11 (Raccoon), 22.11.git.a5c867d9fe9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183619
