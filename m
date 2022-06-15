From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Evolution restore does nothing
Date: Wed, 15 Jun 2022 02:17:53 +0000
Message-ID: <177703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177703
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Importing the configuration of one GNOME Evolution instance in another does nothing. I'm not sure which of the [log messages](https://gist.github.com/l0b0/264f627ccad6e563f28b999d036d3fbe) is the core issue, hence the vague title.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `config.environment.systemPackages` to include `pkgs.evolution`
2. Build the configuration
3. Reboot
1. Use File → Back Up Evolution Data… to create a configuration backup
4. Move the resulting tarball to another machine with a hitherto unused and unconfigured Evolution
5. Start Evolution
6. In the "Restore From Backup" step of the configuration wizard, tick "Restore from a backup file:" and select the tarball above
7. Wait for the progress bar to disappear and Evolution to restart

At this point, Evolution shows an empty local calendar (there should be another calendar there) and if I go back to the email view it re-opens the configuration wizard.

I also tried to remove `pkgs.evolution` from `config.environment.systemPackages` and instead set `programs.evolution.enable = true;`, but that seems to result in just [more error messages](https://gist.github.com/l0b0/ace055ed6c05c925fd212fe8a70d16f3).

I also tried [this](https://github.com/NixOS/nixpkgs/issues/12756), setting `services.gnome.evolution-data-server.enable = true;` and `services.gnome.gnome-settings-daemon.enable = true;`, but the result seems to be the same.

### Expected behavior

The configuration should be imported.

### Additional context

Both machines are running Evolution 3.44.2 on NixOS 22.05.

### Notify maintainers
@bobby285271, @hedning, @jtojnar, @dasj19, @maxeaubrey

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.915.9ff91ce2e4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177703
