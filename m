From: "abvbv" <abvbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: j package is broken (?): update 901 -> 902
Date: Thu, 04 Feb 2021 12:10:21 +0000
Message-ID: <111902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111902
X-GitHub-Login: abvbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: nixpkgs.j

current version: J901
desired version: J902

[The builds on Hydra](https://hydra.nixos.org/job/nixpkgs/staging-next/j.x86_64-linux) are failed since the start of the year. And `nix-shell -p j --run j` doesn't succeed either (the same error as on Hydra):
```
../../../../jsrc/am.c: In function 'jtcasev':
cc1: error: function may return address of local variable [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreturn-local-addr-Werror=return-local-addr8;;]
In file included from ../../../../jsrc/j.h:970,
                 from ../../../../jsrc/am.c:6:
../../../../jsrc/am.c:80:15: note: declared here
   80 |  fauxblockINT(aafaux,4,1);
      |               ^~~~~~
../../../../jsrc/ja.h:360:31: note: in definition of macro 'fauxblockINT'
  360 | #define fauxblockINT(z,n,r) I z[(AKXR(r)>>LGSZI)+(n)]   // define a block, big enough to hold n atoms at rank r, for use in fauxINT
      |                               ^
```
###### Notify maintainers

maintainers: I don't know who to mention here. It looks like there are no real maintainers here: https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/interpreters/j/default.nix

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111902
