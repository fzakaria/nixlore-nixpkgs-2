From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swaylock not getting through pam check, when installed through home-manager
Date: Thu, 03 Feb 2022 19:07:58 +0000
Message-ID: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My `swaylock` is unable to unlock my password/sway DE.

### Steps To Reproduce
1. `sudo nixos-rebuild switch --flake https://git.sr.ht/~x10an14/nixos-config/commit/60d5555977ebc0cd1e6a52b1394fd362f5ba245b#`
1. `home-manager switch --flake https://git.sr.ht/~x10an14/home-manager-config/commit/7d0fcfe9922a7772422d697fc2d70f79901c8c30`
1. Log into sway
1. `swaylock`

### Expected behavior
Correct password input into `swaylock` to unlock and return user to `sway`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I install swaylock/swaylock-effects through home-manager.
Due to https://github.com/NixOS/nixpkgs/issues/143365 I have the below enabled in my flaked nixos configuration (separate/independent flake from my hm config).
```nix
security.pam.services.swaylock = {};
```

This is what appears in the output of `sway` itself (1x per attempted unlock):
```
[pam.c:101] pam_authenticate failed: invalid credentials
```
---
As mentioned in this issue thread (https://github.com/NixOS/nixpkgs/issues/157112#issuecomment-1024250758), I had a similar issue 6 days ago.
But back then that fix referenced worked for me. And has worked until today/yesterday.

It doesn't work, even after updating to latest releases of `nixos-unstable` as shown in above flakes, and explained here: https://github.com/NixOS/nixpkgs/issues/157112#issuecomment-1029282194

### Notify maintainers
@gnxlxnxx @primeos 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158025
