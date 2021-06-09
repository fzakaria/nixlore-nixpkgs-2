From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writeShellScript rejects valid scripts that use extglob
Date: Wed, 09 Jun 2021 10:13:27 +0000
Message-ID: <126344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126344
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`writeShellScript` and `writeShellScriptBin`'s check phase runs the script with `${stdenv.shell} -n` which ignores all commands, including `shopt`, so any script that sets and uses extglob (an option that alters bash's syntax) is rejected, even if valid.

**To Reproduce**

1. Try to build the following derivation:

```nix
pkgs.writeShellScript "foo" ''
  shopt -s extglob
  echo @(foo|bar)
''
```

2. Get this error:

```
error: builder for '/nix/store/gqpa7fk8v7fr5zzl44l1brc0gc408ks0-foo.drv' failed with exit code 2;
       last 2 log lines:
       > /nix/store/d6yjx34nqr4x970dcy9rrnajsdvy9mp3-foo: line 3: syntax error near unexpected token `('
       > /nix/store/d6yjx34nqr4x970dcy9rrnajsdvy9mp3-foo: line 3: `echo @(foo|bar)'
```

**Expected behavior**

This is a valid bash script, so it probably shouldn't be rejected.

**Additional context**

I'm running into this problem because Home Manager's [bash module](https://github.com/nix-community/home-manager/blob/aa36e2d6b481a54b95fbddbecb76076e0f38eb89/modules/programs/bash.nix#L171) uses `writeShellScript` to write the user's initialisation files, and I happen to set and use extglob in my `.bashrc`.

Of course, an immediate solution would be to stop using `writeShellScript` there, but I'm wondering if this problem could arise in other situations.

**Notify maintainers**

It seems like @grwlf added `writeShellScriptBin` and then @deliciouslytyped added `writeShellScript`.
Also pinging @rycee

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126344
