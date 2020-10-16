From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModules: switch runVend flag don't rebuild vendor derivation
Date: Fri, 16 Oct 2020 05:11:56 +0000
Message-ID: <100680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100680
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since the vendor-ed dependencies are included in a fixed-output derivation, if the output is cached then changing the build input (like switch runVend flag or change go.mod) won't cause rebuild automatically.
I'm very surprised when I first encounter this issue and though it's a bug, then I read [this article](https://blog.eigenvalue.net/nix-rerunning-fixed-output-derivations/) to know the detail of the issue. I still think it should be fixed, how do you think the solution proposed in that article?

**To Reproduce**
Steps to reproduce the behavior:
1. build a go package without `runVend` option or `runVend = false;`
2. change to `runVend = true;`
3. build again

**Expected behavior**
build failed `vendorSha256` mismatch error

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100680
