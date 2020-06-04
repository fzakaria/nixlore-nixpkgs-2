From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.shellingham: 1.3.1 -> 1.3.2"
Date: Thu, 04 Jun 2020 11:15:10 +0000
Message-ID: <89475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89475
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e36caa13c6fb461ef2b6ba28942f2f45d8f91fcc.



###### Motivation for this change

As described in #89448, the automatic upgrade to shellingham broke the package. The pypi-tarball of version 1.3.2 does not contain setup.py, which is however required for building the package. 

###### Things done

- [x] checked presence (and absence) of setup.py in tarballs of version 1.3.1 and 1.3.2
- [x] run `nix-build -A python37Packages.shellingham`
- [x] using NixOS

After reverting, the package builds as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89475
base-commit: 47643396031a4318456d19e524770e13aad0dff9
