From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing with fixed key sets wrong permissions on key file
Date: Mon, 17 Jul 2023 21:43:58 +0000
Message-ID: <244059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244059
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to install syncthing with a fixed key, which is set via sops-nix, but the service fails on startup with the error
```
WARNING: Failed to load/generate certificate: save key: open /var/lib/syncthing/.config/syncthing/key.pem: permission denied
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. set following options:
```
{
  services.syncthing = {
    enable = true;
    key = "/run/secrets/syncthing_key"; # use key which was put there by sops-nix

    devices.mobilePhone = { ... };
    folders.sync = { ... };
  };
  users.users.syncthing.extraGroups = [ config.users.groups.keys.name ]; # allow the syncthing user to read the keys
}
```
2. rebuild
3. The syncthing service fails with the following error:
```
WARNING: Failed to load/generate certificate: save key: open /var/lib/syncthing/.config/syncthing/key.pem: permission denied
```
bacause the pre-start-script contains 
```
install -Dm400 -o syncthing -g syncthing /run/secrets/syncthing_key /var/lib/syncthing/.config/syncthing/key.pem
```
which does not allow the syncthing user to overwrite this file when the unit is started again.


### Expected behavior
the service takes the key and starts

### Notify maintainers
none set

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.O
```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11.20230711.f240619`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244059
