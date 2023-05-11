From: "mxxntype" <mxxntype@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Users defined in users.users are unavailable on boot
Date: Thu, 11 May 2023 13:06:00 +0000
Message-ID: <231288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231288
X-GitHub-Login: mxxntype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have set `users.mutableUsers = false`, and I have defined an `astrumaureus` user in `users.users`. After a `nixos-rebuild switch` and a reboot, neither `/etc/passwd` nor `/etc/shadow` contain anything about `astrumaureus`. I also have `users.users.root.password = "root"` set, and _I can login as root_. If I run `nixos-rebuild switch` once again **without changing anything** in the configuration, the output is
```console
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
reviving user 'astrumaureus' with UID 1000
reloading user units for root...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: sshd.service
the following new units were started: home-manager-astrumaureus.service, nix-daemon.service, run-secrets\x2dfor\x2dusers.d.mount, systemd-ask-password-console.path
```
and I can log in as `astrumaureus` without issues. However, whenever I power off and boot again, the `astrumaureus` entry disappears from both `/etc/passwd` and `/etc/shadow` and, well, I can't log in until I build the same configuration with `nixos-rebuild switch`.

### Steps To Reproduce
1. Set `users.mutableUsers = false`, define `root` and `<name>` in `users.users` and define their passwords
2. Rebuild & reboot the system
3. Try and log in as `<name>`

### Expected behavior
It should be possible to log in both as `root` and as `<user>`, as both are declared. `/etc/passwd` and `/etc/shadow` should both contain information about `root` and `<user>` right away.

### Actual behavior
It is only possible to log in as `root`. `/etc/passwd` and `/etc/shadow` contain no information about `<user>` until a `nixos-rebuild switch` is performed. **Rebooting erases them again.**

### Additional context
My repository with the configuration flake: [mxxntype/Aeon](https://github.com/mxxntype/Aeon)
The relevant part of it that defines what I mentioned:
```nix
{
  users.mutableUsers = false;

  programs.fish.enable = true;
  users.extraUsers.astrumaureus = {
    isNormalUser = true;

    name = "astrumaureus";
    description = "The Almighty";

    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "video"
      "audio"
    ];

    passwordFile = config.sops.secrets.astrumaureus-password.path;
    # initialHashedPassword = null;
    # hashedPassword = lib.strings.fileContents config.sops.secrets.astrumaureus-password.path;
    # password = "astrumaureus";
    packages = [ pkgs.home-manager ];
  };

  sops.secrets.astrumaureus-password = {
    sopsFile = ../../secrets.yaml;
    neededForUsers = true;
  };

  home-manager.users.astrumaureus = import ../../../../home/astrumaureus/${config.networking.hostName}.nix;
}
```
The definition of `users.mutableUsers`, `users.users.root.password` and `users.users.astrumaureus` are all in the same file, which is part of my flake. I have tried setting the password for `astrumaureus` with `password`, `initialPassword`, `hashedPassword`, `passwordFile`, same behavior each time. If I change `shell` to, for example, `pkgs.fish`, it will be indeed fish, but only after I rebuild. I declared another user `mock` and set its `password = "mock"`. Could not log in as mock:mock after rebuilding & rebooting, another rebuild made it possible to log in both as `astrumaureus` and `mock`, as expected. So it seems that only root persists across reboots.

I found multiple similar (but not quite the same) issues, but none of the proposed solutions solved my problem. Don't know what to do now, please help!

### Metadata
```console
astrumaureus@Nox ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05.20230506.897876e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zjpd6dn9kza8zl3l17cwgyifsxbvi3nb-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231288
