From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xscreensaver-demo missing from xscreensaver package
Date: Fri, 31 Jul 2020 21:44:14 +0000
Message-ID: <94382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94382
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
xscreensaver-demo is both a way to preview individual screensavers and the frontend for configuring xscreensaver. It should be installed alongside all the other xscreensaver binaries; however, it isn't, although its man page is.

**To Reproduce**
Steps to reproduce the behavior:
```
$ nix-shell -p xscreensaver
$ xscreensaver-demo
xscreensaver-demo: command not found
$ xscreensaver-command -demo
xscreensaver-command: could not exec xscreensaver-demo: No such file or directory
$ find /nix/store/*-xscreensaver-5.44/ -name '*xscreensaver-demo*'
/nix/store/9xsb5679ychfx32z4qprp9q0338rkhib-xscreensaver-5.44/share/xscreensaver/glade/xscreensaver-demo.glade2
/nix/store/9xsb5679ychfx32z4qprp9q0338rkhib-xscreensaver-5.44/share/man/man1/xscreensaver-demo.1.gz
```

**Expected behavior**
`xscreensaver-demo` is available in `$PATH`.

**Notify maintainers**
@7c6f434c (raskin) 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.53, NixOS, 20.09pre236091.28fce082c8c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236091.28fce082c8c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xscreensaver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94382
