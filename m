From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Telegram client (tdesktop) shows most text in monospace
Date: Fri, 09 Jul 2021 09:12:49 +0000
Message-ID: <129733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129733
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After a `nixos-rebuild` and booting into the resulting new system, Telegram showed most UI and content text in some monospace font. Previously such text wasn't in monospace. Some other fonts seem also different, e.g. a serif italic proportional font where Telegram used to have sans italic proportional font.

**To Reproduce**
Steps to reproduce the behavior:
1. be on nixpkgs-unstable
2. launch `telegram-desktop`

or:
1. be in a checkout of `nixpkgs` `master` (currently f29159e2e8f5484eb64d82b9dcb8e15f205f781c)
2. `nix run -f . tdesktop -c telegram-desktop`

**Expected behavior**
Only text intended to represent code or similar stuff should be shown in monospace, other text in a proportional font.

**Screenshots**
How it looked in `/nix/store/1d709yyhi0x54nrmsy4czwrbzsb9blc6-nixos-system-nixos-21.11pre300226.20887e4bbfd/sw/bin/telegram-desktop` a.k.a. `/nix/store/js89hmvfpki2v2b2fdyfkpyzakfkaj0l-telegram-desktop-2.8.4/bin/telegram-desktop`:

![Bildschirmfoto von 2021-07-09 10-49-16](https://user-images.githubusercontent.com/97746/125052611-71985880-e0a4-11eb-9d35-c1d767838ae2.png)

How it looks in `/nix/store/rn54rx0aa1r2mvak88ffibb3xidn75fn-nixos-system-nixos-21.11pre300903.00c86ad1463/sw/bin/telegram-desktop` a.k.a. `/nix/store/fyw97fawn0zy31gxyvgiamiz7bgqkxma-telegram-desktop-2.8.4/bin/telegram-desktop`:

![Bildschirmfoto von 2021-07-09 10-50-56](https://user-images.githubusercontent.com/97746/125052655-7f4dde00-e0a4-11eb-972f-b973a45594a6.png)

**Additional context**
Manually launching the new Telegram version `/nix/store/fyw97fawn0zy31gxyvgiamiz7bgqkxma-telegram-desktop-2.8.4/bin/telegram-desktop` from a system bootet into the old NixOS generation `/nix/store/1d709yyhi0x54nrmsy4czwrbzsb9blc6-nixos-system-nixos-21.11pre300226.20887e4bbfd` has the same effect.

**Notify maintainers**

@primeos @abbradar

**Metadata**
Output of `nix-shell -p nix-info --run "nix-info -m"`:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.47, NixOS, 21.11pre300903.00c86ad1463 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre300903.00c86ad1463, nixos-unstable-21.03pre257780.e9158eca70a"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- tdesktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129733
