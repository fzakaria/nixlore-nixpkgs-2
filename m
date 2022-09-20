From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS options services.xserver.libinput.{touchpad,mouse}.middleEmulation does not work as expected
Date: Tue, 20 Sep 2022 01:13:48 +0000
Message-ID: <191989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191989
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting this setting to false does not disable it in xorg.conf. Running `journalctl -b` I could see the output `"Option "MiddleEmulation" "on"` 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable services.xserver.libinput.{touchpad or mouse}.middleEmulation in your NixOS configurations
2. Rebuild your system
3. Restart X11

### Expected behavior
MiddleEmulation should be set to off in your xorg.conf. Running journalctl -b should allow you to see.

### Additional context
Using `additionalOptions = ''Option "MiddleEmulation" "off"''` does work as expected.

### Notify maintainers
@nh2 @pennae 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.11 (Raccoon), 22.11.20220912.5f326e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(quasi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191989
