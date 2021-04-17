From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_12.llvm fails to build on wendy
Date: Sat, 17 Apr 2021 00:49:08 +0000
Message-ID: <119673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119673
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
wendy, one of the big-parallel build hosts used by hydra.nixos.org, cannot successfully build llvmPackages_12.llvm. This blocks advancing nixos-unstable.

**To Reproduce**
Steps to reproduce the behavior:
1. Use wendy to build llvmPackages_12.llvm. Observe [surprising sadness](https://hydra.nixos.org/build/141548680) :(

or, more realistically:

1. Take the attached CMOV16rm-uops.yaml, and run `llvm-exegesis -mcpu=bdver2 -mode=analysis -benchmarks-file=../../CMOV16rm-uops.yaml -analysis-clusters-output-file=- -analysis-clustering-epsilon=0.1 -analysis-inconsistency-epsilon=0.1 -analysis-numpoints=1 -analysis-clustering=naive`

(a reduced commandline that produces the same assertion failure is `llvm-exegesis -mode=analysis -benchmarks-file=../../CMOV16rm-uops.yaml -analysis-clusters-output-file=- -analysis-numpoints=1`)

**Expected behavior**
A clear and concise description of what you expected to happen.

**Additional context**

The assertion that's tripped by this YAML file is:
```
llvm-exegesis: /home/lukegb/debugit/llvm-project/llvm/include/llvm/MC/MCSchedule.h:348: const llvm::MCSchedClassDesc* llvm::MCSchedModel::getSchedClassDesc(unsigned int) const: Assertion `hasInstrSchedModel() && "No scheduling machine model"' failed.
```
**Notify maintainers**

@lovek323 @7c6f434c @dtzWill @primeos

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: llvmPackages_12.llvm
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119673
