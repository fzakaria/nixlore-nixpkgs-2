From: "anm" <anm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: direwolf does not build: libgps API version might be incompatible
Date: Thu, 30 Sep 2021 17:05:43 +0000
Message-ID: <140059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140059
X-GitHub-Login: anm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
direwolf does not build.

### Additional context

`/build/source/src/dwgpsd.c:64:2: error: #error libgps API version might be incompatible.`

This seems to have been noticed previously as mentioned in this comment on the upgrade of gpsd from 3.22 -> 3.23:
https://github.com/NixOS/nixpkgs/pull/133216#issuecomment-895943208

### Notify maintainers
@lasandell

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.3367.fd8a7fd07da (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(user): `"nixos-21.05pre283367.0a5f5bab0e0, nixpkgs-21.05pre283770.f73da2880a9"`
 - channels(root): `"nixos-21.05.3367.fd8a7fd07da, nixos-hardware, nixos-unstable-21.11pre303315.16105403bdd"`
 - nixpkgs: `/home/anon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140059
