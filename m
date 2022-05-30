From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression: makeCWrapper: unknown argument
Date: Mon, 30 May 2022 10:22:59 +0000
Message-ID: <175456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175456
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Recently something changed/broke in the master of nixpkgs that's now causing previously succeeding builds fail with the following errors:
```
<stdin>: In function 'main':
<stdin>:9:6: error: #error makeCWrapper: Unknown argument --suffix-each
<stdin>:10:6: error: #error makeCWrapper: Unknown argument PATH
<stdin>:11:6: error: #error makeCWrapper: Unknown argument :
<stdin>:12:6: error: #error makeCWrapper: Unknown argument
```
### Steps To Reproduce

nix-shell this:
```
let
  pkgs = (import (builtins.fetchTarball
  "https://github.com/NixOS/nixpkgs/archive/60a08714866da907bc9e63e49a157c8d20893520.tar.gz") {}).pkgs;
  mach-nix = import (builtins.fetchGit {
    url = "https://github.com/DavHau/mach-nix";
    ref = "refs/tags/3.3.0";
  }) { pkgs = pkgs; };
in with pkgs; mkShell {
  buildInputs = [
    (mach-nix.mkPython {
      requirements = ''
        semver
      '';
    })
  ];
}
```
### Expected behavior

It should continue working as it did before

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175456
