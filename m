From: "METROIDHunter9000" <METROIDHunter9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/cups/cups-files.conf is not updated when rebuilding CUPS
Date: Tue, 08 Aug 2023 02:29:12 +0000
Message-ID: <247850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247850
X-GitHub-Login: METROIDHunter9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When making a change to system configuration that requires rebuilding cups - e.g. updating the system or making changes to `services.printing.drivers` - a new path for `cups-progs` is generated in `/nix/store`, but `/etc/cups/cups-files.conf` still uses the old paths.

Therefore, when updating CUPS and cleaning garbage, CUPS will crash when using the web UI; and when installing drivers, the drivers will be unavailable unless you manually edit `/etc/cups/cups-files.conf`

### Steps To Reproduce
1. Enable CUPS with `services.printing.enable = true`
2. Rebuild the system
3. Add a driver with `services.printing.drivers = [ pkgs.cups-brother-hll2375dw ];`
4. Rebuild the system
5. Observe that `/etc/cups/cups-files.conf` was not updated to use the new path to `/nix/store/...cups-progs/`. The file was unchanged. The drivers are unavailable to CUPS.

### Additional context
I am on the unstable branch of nixpkgs and this issue has been with me for a few weeks now, persisting through a couple system updates. Today I learned how to build my own nix package because I needed a printer driver that wasn't in nixpkgs - and so this problem bothered me a lot while testing my package and drove me to write an github issue.

### Notify maintainers
@matthewbauer , you are listed as a maintainer of `cupsd.nix`, so I am tagging you. Please take a look at my problem.

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11.20230728.2a9d660`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247850
