From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `--target-host` and `targetPlatform` are unrelated, yet share their name
Date: Sun, 17 Jul 2022 15:43:46 +0000
Message-ID: <181861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixos-rebuild --target-host` and `targetPlatform` (Nixpkgs) coexist and are used simultaneously, but have (almost) no relation to each other.

The relation they do have is implicit and successfully(!) abstracted away by Nixpkgs, yet users may have to dig into the intricacies of cross-compilation just to understand that they were misled by a homonym.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Read about Nixpkgs cross-compilation
2. Encounter `nixos-rebuild --target-host`
3. Be confused thinking that the platform for that host has to match `targetPlatform`, but it can't be set in NixOS, so what's going on?
4. Read again
5. Give up or really study cross in order to reach the correct conclusion, probably with doubt

### Expected behavior

NixOS uses clear and unambiguous terminology.

### Additional context

Might have encountered this confusion here https://github.com/NixOS/nixpkgs/pull/180222#discussion_r922850479 (unconfirmed)

My suggestion is to rename `--target-host` to `--host`. `nixos-rebuild switch --host livingroom.local` looks entirely unambiguous to me. Same when adding a `--build-host`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181861
