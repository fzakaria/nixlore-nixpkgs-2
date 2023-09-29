From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.fileset: Don't use non-reproducible ulimit for stack overflow testing
Date: Fri, 29 Sep 2023 18:35:34 +0000
Message-ID: <258080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258080
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In https://github.com/NixOS/nixpkgs/pull/255025 I introduced a `lib` test that uses `ulimit -s 100` to artificially limit the stack size to test that the stack wouldn't grow arbitrarily large. However in https://github.com/NixOS/nixpkgs/pull/256417#pullrequestreview-1646573935 (where another test that uses `ulimit -s 100` was introduced) @fricklerhandwerk reported a failure relating to this.

While the number could be increased to say 200 to make it work, it's probably better to not use this after all. It would be hard to come up with a reliable number.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Ran the tests successfully on x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258080
base-commit: aa063ec6e97e86dbfa38f9b7294b05255d8f8da7
