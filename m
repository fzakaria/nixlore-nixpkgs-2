From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-workbench cannot be built after bcrypt update
Date: Thu, 10 Sep 2020 08:46:51 +0000
Message-ID: <97642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97642
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to use `mysql-workbench` I am served with the error message:
```
error: bcrypt-3.2.0 not supported for interpreter python2.7
```

**To Reproduce**
Steps to reproduce the behavior:
1. Make sure you are using latest nixos-unstable
2. Run `nix-shell -p mysql-workbench`

**Expected behavior**
Having `mysql-workbench` in my environment

**Additional context**
`mysql-workbench` uses Python2 paramiko. Paramiko uses bcrypt, however, it does not support Python older than 3.6 since 87371b8f6338af8398410443868c1f7750840c4b.

**Notify maintainers**
@domenkozar - bcrypt's maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97642
