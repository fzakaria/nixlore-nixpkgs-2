From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strip-nondeterminism: broken on Darwin
Date: Sat, 18 Jul 2020 12:28:08 +0000
Message-ID: <93414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93414
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`strip-nondeterminism` doesn't run on Darwin, due to some Perl / shebang errors.

**To Reproduce**
Steps to reproduce the behavior:
1. On Darwin, run the only produced binary `strip-nondeterminism`, ie. `nix-shell -p strip-nondeterminism --run strip-nondeterminism`
2. The following output is produced:
```
/nix/store/c56np5jxpkj9g25s65vmpjx6snakvx4y-perl5.30.1-strip-nondeterminism-1.0.0/bin/strip-nondeterminism: line 22: use: command not found
/nix/store/c56np5jxpkj9g25s65vmpjx6snakvx4y-perl5.30.1-strip-nondeterminism-1.0.0/bin/strip-nondeterminism: line 23: use: command not found
/nix/store/c56np5jxpkj9g25s65vmpjx6snakvx4y-perl5.30.1-strip-nondeterminism-1.0.0/bin/strip-nondeterminism: line 25: use: command not found
/nix/store/c56np5jxpkj9g25s65vmpjx6snakvx4y-perl5.30.1-strip-nondeterminism-1.0.0/bin/strip-nondeterminism: line 26: use: command not found
/nix/store/c56np5jxpkj9g25s65vmpjx6snakvx4y-perl5.30.1-strip-nondeterminism-1.0.0/bin/strip-nondeterminism: line 27: syntax error near unexpected token `qw'
/nix/store/c56np5jxpkj9g25s65vmpjx6snakvx4y-perl5.30.1-strip-nondeterminism-1.0.0/bin/strip-nondeterminism: line 27: `Getopt::Long::Configure(qw(no_ignore_case permute bundling));'
```

**Expected behavior**
The executable should output its help text when run without arguments:
```
Usage: strip-nondeterminism [-v|--verbose] [-t|--type FILETYPE] [-T|--timestamp SECONDS] [--clamp-timestamp] FILENAME
```

**Additional context**
I managed to get it running using a wrapper script that runs `${strip-nondeterminism.fullperl}/bin/perl ${strip-nondeterminism}/bin/strip-nondeterminism`.

**Notify maintainers**
@pSub 

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixpkgs-19.09pre195026.0ee9ceff38f, unstable-20.09pre218717.05f0934825c"`
 - channels(fzanini): `"darwin, home-manager-20.03, nixpkgs-20.03pre215070.a84b797b28e"`
 - nixpkgs: `/Users/fzanini/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - strip-nondeterminism
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93414
