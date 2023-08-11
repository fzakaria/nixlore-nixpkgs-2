From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: substitute* should fail when `--replace` fails
Date: Fri, 11 Aug 2023 17:29:38 +0000
Message-ID: <248565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248565
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, it only prints a warning, which can easily get hidden in the build log. A lot of the missing substitutions only fails at runtime, which can be problematic and hard to debug.

This is the logic that prints the warning, we should be able to just add a non-0 return value like `--subst-var` and `*)`:

https://github.com/NixOS/nixpkgs/blob/fb5e53615b4734ca6eaeeb54b84b8000cdae0389/pkgs/stdenv/generic/setup.sh#L848

### Steps to reproduce

```console
$ nix-shell -p
$ touch foo
$ substitute foo /dev/stdout --replace a b
substituteStream(): WARNING: pattern 'a' doesn't match anything in file 'foo'
$ echo $?
0
```

Pinging people that touched `setup.sh` recently (relatively, this file doesn't get changed much)

@Artturin @roberth @sternenseemann @trofi @ncfavier @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248565
