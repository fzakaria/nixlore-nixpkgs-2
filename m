From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages: generate.sh
Date: Fri, 12 Feb 2021 02:28:26 +0000
Message-ID: <112846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112846
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
when running the generate.sh script to add a new nodePackage, I get the following error
`Error: ENOENT: no such file or directory, open '/nix/store/pr5lnglmrcbbrdl0d2cbgzaln4rk6293-node_node2nix-1.9.0/lib/node_modules/node2nix/nix/node-env.nix'`

Here are the whole content of the file
```
#!/usr/bin/env bash
set -eu -o pipefail

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
node2nix=$(nix-build ../../.. --no-out-link -A nodePackages.node2nix)

cd ${DIR}
rm -f ./node-env.nix
${node2nix}/bin/node2nix -i node-packages.json -o node-packages.nix -c composition.nix
```
I'm guessing that rm -f command is failing.

**To Reproduce**
Steps to reproduce the behavior:
1. add the two packages `@swc/core` and `@swc/cli` to the file located in `./pkgs/development/node-packages/node-packages.json`
2. run the script `cd pkgs/development/node-packages && ./generate.sh`
3. it should give you the failure.

**Expected behavior**
script to run to add a node package should run without failing

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I'm running on darwin, that could explain it.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112846
