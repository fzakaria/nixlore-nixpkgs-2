From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rakudo references gcc-unwrapped
Date: Mon, 19 Oct 2020 22:23:46 +0000
Message-ID: <101097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101097
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Rakudo depends on gcc unwrapped noticeably increasing closure size

**To Reproduce**
Steps to reproduce the behavior:
1. Build rakudo
2. Run `nix why-depends nixos.rakudo nixos.gcc-unwrapped`

**Expected behavior**
Rakudo shouldn't depend on gcc. However, currently it does depend on gcc which causes closure bloat.
```
$ nix why-depends nixos.rakudo nixos.gcc-unwrapped
/nix/store/a71mv9cbi7vmp5x3g6zgg3dlap7raax1-rakudo-2020.08.2
╚═══share/perl6/runtime/dynext/libperl6_ops_moar.so: …....0 .............../nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/lib/gcc/x86_64-unknow…
    => /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@thoughtpolice @vrthra @stigtsp

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70, NixOS, 20.09beta1083.51aaa3fa1b6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09beta1083.51aaa3fa1b6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- rakudo
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101097
