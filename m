From: "diegobfernandez" <diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: babashka (GraalVM) have broken UTF-8 support
Date: Tue, 10 Oct 2023 07:25:15 +0000
Message-ID: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After #257292 babashka can't display Unicode characters

I have a babashka script that outputs the following JSON:
```json
{"text":"󰖨","alt":"light","tooltip":"light","class":["light"]}
```
The text is a Nerd Font Symbol code point.

After 88c5afe1535bc94ee275432ac5fcf50dd6579581 the output is:
```json
{"text":"?","alt":"light","tooltip":"light","class":["light"]}
```

### Steps To Reproduce
Steps to reproduce the behavior:
```console
[user@system:~]$ bb -e '(prn "bépo àê")'
"b??po ????"
```

### Expected behavior
```console
[user@system:~]$ bb -e '(prn "bépo àê")'
"bépo àê"
```

### Additional context

This has been fixed in the past by #153457

I did not test other packages that could be affected by the PR.

### Notify maintainers

@thiagokokada 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.05 (Stoat), 23.05.20231007.5a237ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(zealouscupuacu): `"nixos-22.11, nixos-unstable"`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260161
