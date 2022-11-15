From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-keyring: 100%CPU since glib 2.74.1
Date: Tue, 15 Nov 2022 14:13:51 +0000
Message-ID: <201324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201324
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Describe the bug
Since glib 2.74.1 (https://github.com/NixOS/nixpkgs/commit/0b5be61ca10651c60fb762e4332d9725a5cc4624), gnome-keyring via PAM
(`session optional …gnome-keyring-42.1/lib/security/pam_gnome_keyring.so auto_start`) gets stuck at 100%CPU usage without appearent reason. AFAICT it works correctly (the user-session instance, e.g. via DBUS, successfully unlocks the login keyring with the user's password).


### Steps To Reproduce
```nix
{
  security.pam.services.login.enableGnomeKeyring = true;

  systemd.user = {
    # Eagerly start gnome-keyring to not time out the pam daemon when we don't start a
    # consumer in time.
    services.gnome-keyring = {
      serviceConfig.Type = "dbus";
      serviceConfig.BusName = "org.gnome.keyring";
      serviceConfig.Restart = "on-failure";

      script =
        "/run/wrappers/bin/gnome-keyring-daemon --start --foreground --components=secrets";
    };
    # To wait until pam instance has started.
    paths.gnome-keyring = {
      wantedBy = [ "default.target" ];
      partOf = [ "default.target" ];
      pathConfig = { PathExists = "%t/keyring/control"; };
      unitConfig = { ConditionUser = "…"; };
    };
  };
}
```

### Additional context
Problems disappears when overriding gnome-keyring with the glib version before 0b5be61ca10651c60fb762e4332d9725a5cc4624.

### Notify maintainers
@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.8, NixOS, 22.11 (Raccoon), 22.11.20221113.fc07622`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201324
