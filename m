From: "harbinger0x7c0" <harbinger0x7c0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'pew' installs but lacks dependencies
Date: Tue, 19 Jan 2021 02:35:14 +0000
Message-ID: <109883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109883
X-GitHub-Login: harbinger0x7c0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Adding 'pew' to systemPackages or installing it in a user environment succeeds, but 'pew' cannot then find 'virtualenv'.

**To Reproduce**
Steps to reproduce the behavior:
1. `> $nix-env -iA nixos.pew`
`installing 'pew-1.2.0' `
`building '/nix/store/170459d2ii3hxifglq9g02ppd48p8pa2-user-environment.drv'...`
`created 18 symlinks in user environment`

2. `> $pew new test`
`/nix/store/v72cj06nk69cynckz2s12rhar25k1h7v-python3-3.8.5/bin/python3.8: No module named virtualenv`
`Error while trying to remove the /home/vtechev/.local/share/virtualenvs/test env:`
`No such file or directory`

**Expected behavior**
New Python virtual environment named 'test' created and activated.

**Additional context**
I'm in the process of upgrading several systems from 19.03. Encountered this issue both upgrading directly from 19.03 to 20.09, and upgrading incrementally through 19.09 and 20.03, which required me to remove 'pew' for the upgrade to 20.03. I have not tried a fresh install of 20.09.

Note that I have a nixos 19.09 channel available in the metadata below. I was able to install pew 1.1.2 using the expression from nixos 19.09 successfully.

**Notify maintainers**
@berdario 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 20.09.2642.88f00e7e12d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2642.88f00e7e12d, nixos-19-19.09.2522.75f4ba05c63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- pew
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109883
