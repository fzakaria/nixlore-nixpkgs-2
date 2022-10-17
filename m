From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deltachat-cursed immediately crash at runtime
Date: Mon, 17 Oct 2022 08:24:18 +0000
Message-ID: <196371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196371
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

deltachat-cursed immediately crash at runtime

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p deltachat-cursed`
2. `delta`
3. get an error message
```
Traceback (most recent call last):
  File "/nix/store/wdv9b22xrcjbrzwp27misw4zj2cpx703-deltachat-cursed-0.7.1/bin/.delta-wrapped", line 6, in <module>
    from deltachat_cursed.main import main
  File "/nix/store/wdv9b22xrcjbrzwp27misw4zj2cpx703-deltachat-cursed-0.7.1/lib/python3.10/site-packages/deltachat_cursed/main.py", line 13, in <module>
    from .application import Application
  File "/nix/store/wdv9b22xrcjbrzwp27misw4zj2cpx703-deltachat-cursed-0.7.1/lib/python3.10/site-packages/deltachat_cursed/application.py", line 25, in <module>
    from .widgets.composer import ComposerWidget
  File "/nix/store/wdv9b22xrcjbrzwp27misw4zj2cpx703-deltachat-cursed-0.7.1/lib/python3.10/site-packages/deltachat_cursed/widgets/composer.py", line 9, in <module>
    from emoji.unicode_codes import EMOJI_UNICODE_ENGLISH
ImportError: cannot import name 'EMOJI_UNICODE_ENGLISH' from 'emoji.unicode_codes' (/nix/store/djhzlhsqrwwa4ncal1fsd2jwqq74dqn1-python3.10-emoji-2.1.0/lib/python3.10/site-packages/emoji/unicode_codes/__init__.py)
```
### Expected behavior

it shouldn't crash

### Notify maintainers

@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20221013.ba187fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9z3mf509n245ydbsx13ygcp7w4yc3s5g-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196371
