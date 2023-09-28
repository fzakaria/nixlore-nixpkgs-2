From: "rouven0" <rouven0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Thu, 28 Sep 2023 21:36:11 +0000
Message-ID: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904
X-GitHub-Login: rouven0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `systemd-vconsole-setup` service fails on boot in stage 1 after upgrading to systemd 254. The unit only fails when the option `console.font` is set to something else than `null`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a nixos configuration using systemd 254 and systemd in stage 1
2. Set the `console.font` option (for example to `Lat2-Terminus16`)
3. Deploy the system and reboot

### Expected behavior
Everything boots up as normal.

### Logs
```
Sep 28 21:47:08 localhost systemd-vconsole-setup[228]: setfont: ERROR setfont.c:434 kfont_load_font: Unable to find file: Lat2-Terminus16
Sep 28 21:47:08 localhost systemd-vconsole-setup[226]: /nix/store/lis062kl76zzwsw9li7m1vjqxh333daf-kbd-2.6.2/bin/setfont failed with exit status 66.
Sep 28 21:47:08 localhost systemd-vconsole-setup[226]: Setting source virtual console failed, ignoring remaining ones
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20230927.8a86b98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257904
