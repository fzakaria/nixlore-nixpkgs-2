From: "schmensch" <schmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MultiMC secrets
Date: Wed, 27 Oct 2021 17:14:36 +0000
Message-ID: <143191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143191
X-GitHub-Login: schmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

MultiMC needs secrets to make Microsoft Accounts function properly. These secrets are only in the official builds from multimc.org, not the custom builds packages by nix.

This means Microsoft Accounts don't work properly.

I would maybe package the official binaries from multimc.org in a seperate package, or drop the source-based package alltogether, because it's kinda pointless considering Microsoft Accounts don't work with it.

Another option would be to allow the user to provide their own secrets during the build process, or having the secrets be provided from nix.

### Steps to reproduce

- Install multimc via nix
- Not able to log in via microsoft account

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre324423.34ad3ffe08a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143191
