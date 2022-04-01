From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.mkDerivation: fix pkg-config cross
Date: Fri, 01 Apr 2022 07:39:36 +0000
Message-ID: <166781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166781
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

When cross compiling the pkg-config binary is prefixed and cabal
needs to be made aware of this.

Note: the `--with-pkg-config` flag can't be added unconditionally
because if the package doesn't need pkg-config (thus pkg-config
is not in the PATH) cabal consider this a hard failure.

###### Things done

- [x] Tested compilation of some libraries using `libraryPkgconfigDepends`:
  - `pkgsStatic.haskellPackages.alsa-core`
  - `pkgsStatic.haskellPackages.libffi`
  - `pkgsStatic.haskellPackages.Xauth`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166781
base-commit: e5622af8b65d6f1aecf31f8466b4117afd8882ac
