From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: greetd's tuigreet needs `/var/cache/tuigreet`
Date: Thu, 10 Aug 2023 09:37:31 +0000
Message-ID: <248323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248323
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`tuigreet` requires `/var/cache/tuigreet` in order to store persistent information about the last session and user for the `--remember*` flags.

### Steps To Reproduce
```nix
{pkgs, ... }: {
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
          command = ''
            ${pkgs.greetd.tuigreet}/bin/tuigreet \
              --sessions /run/current-system/sw/share/wayland-sessions/:/run/current-system/sw/share/xsessions/ \
              --remember \
              --remember-user-session \
              --user-menu \
              --power-shutdown /run/current-system/systemd/bin/systemctl poweroff \
              --power-reboot /run/current-system/systemd/bin/systemctl reboot
          '';
        };
    };
  };
}
```
### Expected behavior

`tuigreet` remembers the session I picked.

### Additional context
Basically the same as https://github.com/apognu/tuigreet/issues/33 .

My hotfix so far:
```nix
{... }: {
  systemd.tmpfiles.rules = [
    "d '/var/cache/tuigreet' - greeter greeter - -"
  ];
}
```
### Notify maintainers
@luc65r
@ivar

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.20230808.7828754`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248323
