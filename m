From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The keyboard layout does not change after modifying config
Date: Mon, 20 Dec 2021 21:05:02 +0000
Message-ID: <151462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151462
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Keyboard layout does not switch to the one specified in config.

### Steps To Reproduce
Steps to reproduce the behavior:
1. put following into configuration.nix
```
 # Enable the X11 windowing system.
  services.xserver = {
      enable = true;
      layout = "cz";
      xkbVariant = "coder";
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;  
  };
```
2. run `sudo nixos-rebuild switch`

### Expected behavior
The layout should now be czech coder variant.

### Additional context
When I run `setxkbmap -layout cz -variant coder` the layout changes to the correct one.
But after every reboot, it switches back to the US layout.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev
copying path '/nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(miki): `""`
 - channels(root): `"nixos-22.05pre338911.03ec468b140"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/151462
