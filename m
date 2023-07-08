From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bubblewrap of applications/networking/dropbox confuses nautilus.
Date: Sat, 08 Jul 2023 19:02:42 +0000
Message-ID: <242324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242324
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nautilus-dropbox` (or `dropbox-cli`) checks a PID set by the dropbox daemon to determine if it is running. Because the daemon is now using flatpak's bubblewrap, it sets the PID from within its own namespace. Nautilus therefore thinks the daemon isn't running, and won't perform many commands. This is also likely breaking the dropbox daemon's internal limit-to-one-instance check.

See issue report at https://github.com/dropbox/nautilus-dropbox/issues/122 for more details.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add configuration like this and `nixos-rebuild switch`:
```
  systemd.user.services.dropbox = {
    description = "Dropbox";
    wantedBy = [ "default.target" ];
    environment = {
      QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
      QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;
    };
    serviceConfig = {
      ExecStart = "${lib.getBin pkgs.dropbox}/bin/dropbox";
      ExecReload = "${lib.getBin pkgs.coreutils}/bin/kill -HUP $MAINPID";
      KillMode = "control-group";
      Restart = "on-failure";
      PrivateTmp = true;
      ProtectSystem = "full";
      Nice = 10;
    };
  };
  environment.systemPackages = with pkgs; [
    dropbox-cli
  ];
```
2. Run `dropbox status`, observe 'Dropbox isn't running!' message.
3. Run `systemctl --user status dropbox.service`, confirm dropbox actually is running.

To confirm the broken PID behaviour:
1. `cat ~/.dropbox/dropbox.pid`
2. `ps -p {pid} -o comm=`, confirm it isn't dropbox.

### Expected behavior
`~/.dropbox/dropbox.pid` is set to correct PID; `dropbox status` reports actual status.

### Additional context
The suggested solution in the `nautilus-dropbox` issue linked above is to add `unsharePid = false;` as an argument to `buildFHSEnv` in the dropbox specification. I'll open a PR that does this.

### Notify maintainers
@ttuegel

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1784.d8bb6c681cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-hardware, nixos-unstable"`
 - channels(adc): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242324
