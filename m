From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Sat, 24 Oct 2020 06:51:06 +0000
Message-ID: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add python diagrams library. Generate nice architecture diagrams
with python code, allowing for rapid iteration.

The images are rendered using dot from graphviz. It outputs your choice of `[png jpg svg pdf]`

Closes #101532

###### Things done
I generated some diagrams using this library, with both of the following shell expressions. There are [many examples](https://diagrams.mingrammer.com/docs/getting-started/examples) on the project's website.
```
nix-shell -I nixpkgs=./ -p python3 python3Packages.diagrams python3Packages.graphviz
```
```
nix-shell -I nixpkgs=./ -E 'with import <nixpkgs> {}; (python3.withPackages (ps: [ps.diagrams ps.graphviz])).env'
```
The closure size is ~150M.
The library itself has ~20M in images.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101533
base-commit: e253de2218640b9832710b8c7f3c38c400296638
