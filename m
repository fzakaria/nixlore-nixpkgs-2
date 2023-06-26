From: "jamesdbrock" <jamesdbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages pyside6 egg-info
Date: Mon, 26 Jun 2023 10:43:31 +0000
Message-ID: <239905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239905
X-GitHub-Login: jamesdbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I 

```nix
python310.withPackages (p: with p; [              
   pyside6                                                                
```

Then the [__pyside6__](https://github.com/NixOS/nixpkgs/blob/73b17bf327953b64c0acfe6cead40a7ffc4fd41f/pkgs/development/python-modules/pyside6/default.nix) package doesn’t get “installed.”

I think this is because the __pyside6__ `postInstall` doesn’t copy the `egg-info` information like the __pyside2__ package does?

https://github.com/NixOS/nixpkgs/blob/73b17bf327953b64c0acfe6cead40a7ffc4fd41f/pkgs/development/python-modules/pyside2/default.nix#L71-L75

See the difference:

```
$ ls $(nix path-info github:nixOS/nixpkgs/nixos-23.05#python310Packages.pyside2)/lib/python3.10/site-packages/
PySide2  PySide2.egg-info
```
```
$ ls $(nix path-info github:nixOS/nixpkgs/nixos-23.05#python310Packages.pyside6)/lib/python3.10/site-packages/
PySide6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239905
