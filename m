From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smartd: notification scripts are broken
Date: Thu, 04 Aug 2022 05:37:30 +0000
Message-ID: <185095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185095
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I noticed that `smartd` was failing to run warning scripts after enabling it. This appears to be caused by [configure.ac in smartmontools building these scripts with a hardcoded PATH](https://github.com/smartmontools/smartmontools/blob/34653e284d6c18a7cc214a35104902c09ea34364/smartmontools/configure.ac#L259-L265):
```bash
$ cat /nix/store/9z87pd6af28vs3q2bw3bmjvk128zfjzp-smartmontools-7.3/etc/smartd_warning.sh
...
# Set by config.status
export PATH="/usr/local/bin:/usr/bin:/bin"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.smartd` in configuration.nix:
```nix
{
  services.smartd = {
    enable = true;
    autodetect = true;
    defaults.autodetected = "-M test -a";
  };
}
```
2. Check status of smart with `systemctl smartd`:
```bash
$ systemctl status smartd
...
Aug 03 01:57:14 nix smartd[158753]: /nix/store/9z87pd6af28vs3q2bw3bmjvk128zfjzp-smartmontools-7.3/etc/smartd_warning.sh: line 125: sed: command not found
...
```
### Expected behavior
`smartd` successfully generated a notification.

### Additional context
I tried to fix this in https://github.com/NixOS/nixpkgs/pull/185094. configure.ac in smartmontools stops hardcoding PATH if you specify `--with-scriptpath=no`. This can be done when `enableMail` is false.

### Notify maintainers

@Frostman

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11.20220731.5857574`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185095
