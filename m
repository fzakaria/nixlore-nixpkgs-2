From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picotts: Reads out random characters
Date: Fri, 14 Jul 2023 18:08:41 +0000
Message-ID: <243524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243524
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pico2wav` in `picotts` reads out random characters instead of the given text.

### Steps To Reproduce
Steps to reproduce the behavior:

```
$ nix shell nixpkgs#picotts
$ pico2wave -w /tmp/out.wav "This is a test"; aplay /tmp/out.wav
$ pico2wave -w /tmp/out.wav "This is a test"; aplay /tmp/out.wav
$ pico2wave -w /tmp/out.wav "This is a test"; aplay /tmp/out.wav
```

### Expected behavior

You should head “This is a test”. Instead it reads out different characters every time “Double-u”, “Simple Quote”, “Hyphen” or nothing at all. It doesn’t make much sense to me.


### Notify maintainers

@canndrew

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
/tmp $ nix-shell -p nix-info --run "nix-info -m"^J
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4, NixOS, 23.05 (Stoat), 23.05.20230529.0f7f5ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(jojo): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243524
