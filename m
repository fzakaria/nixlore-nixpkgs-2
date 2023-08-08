From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `code tunnel` doesn't work since update to VS Code 1.81.0
Date: Tue, 08 Aug 2023 10:57:12 +0000
Message-ID: <247921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247921
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`code tunnel` doesn't work anymore due to a missing binary in the VS Code package. I do not yet know whether it is an upstream issue or not.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#vscode-fhs` (FHS required for vscode-server to work properly, because it downloads arbitrary binaries)
2. `code tunnel`
3. Observe `ENOENT` error due to a missing file

### Expected behavior
`code tunnel` runs successfully

### Screenshots
n/a

### Additional context
Bisection revealed 754c7b7c0261225b9581cb7464394e1b52c92410 as the commit introducing the bug.

### Notify maintainers
 - @K900 as author of the commit revealed by bisection
 - @eadwu @Synthetica9 @maxeaubrey @bobby285271 @Enzime as maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247921
