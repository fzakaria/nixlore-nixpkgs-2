From: "pinkisemils" <pinkisemils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider moving user supplied PipeWire config to a separate file.
Date: Fri, 09 Dec 2022 11:50:46 +0000
Message-ID: <205289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205289
X-GitHub-Login: pinkisemils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to configure PipeWire to load a module (`libpipewire-module-raop-discover`),  the produced configuration file had the module declared at the start of the modules list. Since this module depends on other modules, `pipewire` will fail to start. Instead of combining the user supplied config with the _default_ config values, maybe it should be stored as a separate file in `/etc/pipewire/pipewire.conf.d/user.conf` ?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following config option to your NixOS configuration, version 22.11.
```nix
services.pipewire.config.pipewire = {
    "context.modules" = [ { name = "libpipewire-module-raop-discover" ;  } ];
};
```
2. Start or restart pipewire via `systemctl --user restart pipewire` and observe it failing to start.


### Expected behavior
PipeWire should work as intended, not fail to start and load the RAOP module. 


### Additional context
I have worked around this issue by just creating the config file I wanted myself via `environment.etc."pipewire/pipewire.conf.d/...` 

### Notify maintainers
The metadata lists the freedesktop team as the maintainers, so I'm just going by git-blame.
@talyz @jansol 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"
 - host os: `Linux 6.0.11, NixOS, 22.11 (Raccoon), 22.11.726.04a75b2eecc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - channels(emilsp): `"nixos-22.11, nixpkgs-22.11, stable-22.11"`
 - nixpkgs: `/home/emilsp/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205289
