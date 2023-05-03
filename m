From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `weechat-otr` fails on nixpkgs-unstable (Python 3.10)
Date: Wed, 03 May 2023 15:03:59 +0000
Message-ID: <229690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229690
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `weechat` plugin `weechat-otr` fails to load.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Activate `weechat-otr` plugin.
2. Start `weechat`.

The following error is thrown:
```
 python: loading script "/nix/store/y0w5d975x1yghqi30yrbizw5nsw2pblg-weechat-otr-1.9.2/share/weechat_otr.py"
  python: stdout/stderr (?): Traceback (most recent call last):
  python: stdout/stderr (?):   File "/nix/store/y0w5d975x1yghqi30yrbizw5nsw2pblg-weechat-otr-1.9.2/share/weechat_otr.py", line 46, in <module>
  python: stdout/stderr (?):     import potr
  python: stdout/stderr (?):   File "/nix/store/xkmcws2sl1hhl97s9ihc5n3r3jp7z2lj-weechat-otr-env/lib/python3.10/site-packages/potr/__init__.py", line 21, in <module>
  python: stdout/stderr (?):     from potr import context
  python: stdout/stderr (?):   File "/nix/store/xkmcws2sl1hhl97s9ihc5n3r3jp7z2lj-weechat-otr-env/lib/python3.10/site-packages/potr/context.py", line 43, in <module>
  python: stdout/stderr (?):     from potr import crypt
  python: stdout/stderr (?):   File "/nix/store/xkmcws2sl1hhl97s9ihc5n3r3jp7z2lj-weechat-otr-env/lib/python3.10/site-packages/potr/crypt.py", line 25, in <module>
  python: stdout/stderr (?):     from potr.compatcrypto import SHA256, SHA1, SHA1HMAC, SHA256HMAC, \
  python: stdout/stderr (?):   File "/nix/store/xkmcws2sl1hhl97s9ihc5n3r3jp7z2lj-weechat-otr-env/lib/python3.10/site-packages/potr/compatcrypto/__init__.py", line 21, in <module>
  python: stdout/stderr (?):     from potr.compatcrypto.pycrypto import *
  python: stdout/stderr (?):   File "/nix/store/xkmcws2sl1hhl97s9ihc5n3r3jp7z2lj-weechat-otr-env/lib/python3.10/site-packages/potr/compatcrypto/pycrypto.py", line 27, in <module>
  python: stdout/stderr (?):     from Crypto.PublicKey import DSA
  python: stdout/stderr (?):   File "/nix/store/xkmcws2sl1hhl97s9ihc5n3r3jp7z2lj-weechat-otr-env/lib/python3.10/site-packages/Crypto/PublicKey/DSA.py", line 88, in <module>
  python: stdout/stderr (?):     from Crypto.PublicKey import _DSA, _slowmath, pubkey
  python: stdout/stderr (?):   File "/nix/store/xkmcws2sl1hhl97s9ihc5n3r3jp7z2lj-weechat-otr-env/lib/python3.10/site-packages/Crypto/PublicKey/_DSA.py", line 53
  python: stdout/stderr (?):     if pow(2,159L) < q < pow(2,160L):
  python: stdout/stderr (?):                ^
  python: stdout/stderr (?): SyntaxError: invalid decimal literal
 python: unable to parse file "/nix/store/y0w5d975x1yghqi30yrbizw5nsw2pblg-weechat-otr-1.9.2/share/weechat_otr.py"
```
### Notify maintainers
@oxzi

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12-zen1, NixOS, 23.05 (Stoat), 23.05pre480050.1a411f23ba2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229690
