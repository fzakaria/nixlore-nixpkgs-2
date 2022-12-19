From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.borgmatic.enable does not enable borgmatic.timer
Date: Mon, 19 Dec 2022 21:47:25 +0000
Message-ID: <206928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206928
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting `borgmatic.timer = true` results in borgmatic.timer unit to be installed but not enabled. This results in borgmatic.service not being run automatically.

### Steps To Reproduce

1. Enable borgmatic in `configuration.nix`:

```nix
services.borgmatic = {
  enable = true;
  settings = {
    # omitted
  };
};
```

2. Rebuild the system.

3. Inspect the systemd timers:

```console
$ systemctl list-timers | grep borgmatic # empty output
$ systemctl status borgmatic.timer
○ borgmatic.timer - Run borgmatic backup
     Loaded: loaded (/etc/systemd/system/borgmatic.timer; linked; preset: enabled)
     Active: inactive (dead)
    Trigger: n/a
   Triggers: ● borgmatic.service
```

### Expected behavior

borgmatic.timer is enabled and scheduled for execution.

### Additional context

`systemd.timers.borgmatic.enable = true` does not have an effect (besides adding borgmatic.timer.d/overrides.conf).

Starting the timer manually enables the timer:
```console
# systemctl start borgmatic.timer
$ systemctl list-timers
NEXT                        LEFT          LAST                        PASSED    UNIT                         ACTIVATES
Tue 2022-12-20 02:53:08 CET 4h 12min left Mon 2022-12-19 22:24:08 CET 16min ago borgmatic.timer              borgmatic.service
```

### Notify maintainers

@pennae @dotlambda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 23.05 (Stoat), 23.05.20221218.04f574a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(raindev): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206928
