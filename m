From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: toPythonModule(toPythonApplication) could add(remove) python version prefixes in the store path
Date: Sat, 06 Jun 2020 04:29:41 +0000
Message-ID: <89593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89593
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toPythonApplication` seems to imply this:
https://github.com/NixOS/nixpkgs/blob/5f0bd4d70f18b3499005eb61a34acb98c9b05756/pkgs/top-level/python-packages.nix#L90-L93
But it doesn't work as it sets `passthru.name`:
```
nix-repl> (import <nixpkgs> {}).sqlmap  
«derivation /nix/store/6h6gd086bz4z85knyamnlkh3p1qvrvxy-python3.7-sqlmap-1.4.5.drv»

nix-repl> (import <nixpkgs> {}).sqlmap.name
"sqlmap-1.4.5"
```
The benefit of the current approach is that it may save some rebuilds in some cases. In case of `toPythonModule` many packages may need to be rebuilt because of `enablePython = true` settings. And, presumably, builds that go into `toPythonApplication` are not very heavy ones.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89593
