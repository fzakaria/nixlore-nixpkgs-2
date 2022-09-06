From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems: uname.processor is "uname -m", not "uname -p"
Date: Tue, 06 Sep 2022 04:48:07 +0000
Message-ID: <189958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The comment in lib/systems/default.nix for uname.processor indicates that it should match `uname -p`.  I tried that command and found that it reports `unknown` on all of these machines:

- `x86_64-linux`
- `aarch64-linux`
- `mips64el-linux`
- `powerpc64le-linux`

The command `uname -m` reports the expected value on all of the above.

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I think the comment is wrong.  So I fixed it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189958
base-commit: 52cbdf3310149f52010fb141993835cc0ea8b955
