From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: remove nand0p as maintainer
Date: Fri, 14 May 2021 14:10:27 +0000
Message-ID: <122994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122994
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

While looking at the sphinx package (#122189) I noticed it was heavily
undermaintained, which is when we noticed nand0p has been inactive for
roughly 18 months. It is therefore prudent to assume they will not be
maintaining their packages, modules and tests.

- Their last contribution to nixpkgs was in 2019/12
- On 2021/05/08 I wrote them an email to the address listed in the
  maintainer-list, which they didn't reply to.

E-Mail contents:
https://gist.github.com/mweinelt/4c2ffbb8214e58a7630b3da68e8c45a0

Open questions:
- How long do we want to wait for them to reply?
- Should we remove the maintainer handle as well?

What was done:
```
find pkgs -iname "*.nix" -exec sed -i 's/nand0p //' {} \\;
find nixos -iname "*.nix" -exec sed -i 's/nand0p //' {} \\;
```
cc @dotlambda @vcunat @nand0p

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122994
base-commit: 8605692f100cb588ddd91dab0425ebb49235c30e
