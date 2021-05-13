From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot override systemd user units in NixOS
Date: Thu, 13 May 2021 17:51:09 +0000
Message-ID: <122870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122870
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you define a systemd user unit with the same name as an installed user unit, `/etc/systemd/user/<unit>.d/overrides.conf` won't be generated like it is for system units, and the upstream unit defined in `/run/current-system/sw/share/systemd/user/<unit>` will be loaded instead.

**To Reproduce**
Steps to reproduce the behavior:
1. Define a systemd user unit with the same name as an installed user unit. For example:
```nix
{ config, pkgs, ... }:

{
  # NOTE: replay-sorcery isn't currently packaged in nixpkgs
  environment.systemPackages = [ pkgs.replay-sorcery ];
  systemd.packages = [ pkgs.replay-sorcery ];

  # System capabilities required for hardware accelerated video capture
  # https://ffmpeg.org/ffmpeg-devices.html#kmsgrab
  security.wrappers.replay-sorcery = {
    source = "${pkgs.replay-sorcery}/bin/replay-sorcery";
    capabilities = "cap_sys_admin+ep";
  };

  systemd.user.services.replay-sorcery = {
    serviceConfig.ExecStart = [
      "" # Tell systemd to clear the existing ExecStart list, to prevent appending to it.
      "${config.security.wrapperDir}/replay-sorcery"
    ];
  };
}
```
2. Start the unit: `system start --user unit`
3. `systemctl status --user unit` will not show that a `Drop-In` was loaded like it does for an overrided system unit. For example:
```
    Drop-In: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-system-units/bluetooth.service.d
             └─overrides.conf
```
**Expected behavior**
`/etc/systemd/user/<unit>.d/overrides.conf` should be generated for user units & the `Drop-In` should be loaded when the unit is started:
```
    Drop-In: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-user-units/replay-sorcery.service.d
             └─overrides.conf
```
**Additional context**
It seems like this bug may have been introduced by NixOS/nixpkgs#97801. Specifically since "/share/systemd" was added to environment.pathsToLink which would cause upstream units to take priority over units defined in /etc/systemd. Although, I'm not sure if that change would also affect generating a overrides.conf file. I'll have to rebuild my system to verify this. @rycee

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.19, NixOS, 21.05.git.459822f3484 (Okapi)` (built with modified nixpkgs based on 65d6153aec85c8cb46023f0a7248628f423ca4ee)
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre287596.ae1c8ede09b, nur"`
 - channels(kira): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122870
