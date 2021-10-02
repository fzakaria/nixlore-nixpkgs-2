From: "Shoshele" <Shoshele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Custom getty systemd unit is generated with errors on unstable
Date: Sat, 02 Oct 2021 18:04:44 +0000
Message-ID: <140304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140304
X-GitHub-Login: Shoshele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A change after 21.05 breaks a systemd service unit I use to override getty for a single tty. It seems to be caused by a change in how systemd units are processed in general, services built with unstable nix come with erroneous Exec lines and are called drop-in override.conf.
```
systemd.services."autovt@tty1".description = "Autologin at the TTY1";
systemd.services."autovt@tty1".after = [ "systemd-logind.service" ];
systemd.services."autovt@tty1".wantedBy = [ "multi-user.target" ];
systemd.services."autovt@tty1".serviceConfig =
{ ExecStart = [
    ""  # override upstream default with an empty ExecStart
    "@${pkgs.utillinux}/sbin/agetty agetty --login-program ${pkgs.shadow}/bin/login --autologin nixos --noclear %I $TERM"
  ];
  Restart = "always";
  Type = "idle";
};
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the code snippet above to configuration.nix on unstable.
2. nixos-rebuild boot
3. Reboot.

### Expected behavior
On 21.05 the service causes the user nixos to be automatically logged in on tty1 after boot or logging out, while other ttys function as normal.

### Additional context
[I've written about the testing I did here.](https://discourse.nixos.org/t/unstable-channel-breaks-systemd-automatic-login-service/15291)
The problem seems to be that unstable generates an exec line containing `/nix/store/3srhn7p8d5h7w2jz19nz75qvqbwc76ln-shadow-4.8.1/bin/login -- "" "" "" "" "" ""` while 21.05 generates an exec line containing `/nix/store/61z6l8p3f14hgz29j607bg1d37sn5d86-shadow-4.8.1/bin/login -f`
The issue is easy to reproduce in a virtual machine with a minimal configuration.nix (that information is in the discourse).

### Notify maintainers

@andir @Mic92
You two are listed on [this commit](https://github.com/NixOS/nixpkgs/commit/64556974b6674338a227d559975c9b4710f6e751), which touched a number of files affecting systemd ([including the getty service](https://github.com/NixOS/nixpkgs/blob/64556974b6674338a227d559975c9b4710f6e751/nixos/modules/services/ttys/getty.nix)). I don't actually understand the code committed, so please don't take offence if it's an unrelated change, it simply stood out to me as a likely culprit since it too adds an autovt@ service.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.69, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre319562.c21ba4f7bb4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140304
