From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `keyd` only remaps laptop keyboard
Date: Sat, 15 Apr 2023 20:53:38 +0000
Message-ID: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using the experimental `services.keyd` to try and remap some keys. It remaps the keys properly on my laptop's built-in keyboard, but not an external keyboard that I plugged in.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the unstable version of `nixpkgs`
2. Set this in `configuration.nix`
```nix
{
  # ...
  services.keyd = {
    enable = true;
    ids = [ "*" ];
    settings = {
      main = {
        capslock = "overload(meta, esc)";
        esc = "capslock";
      };
    };
  };
}
```
### Expected behavior
Since `ids` is set to `[ "*" ]`, *all* keyboards should have their bindings remapped, regardless of whether they are internal or not.

### Screenshots
N/A

### Additional context
I am running NixOS 22.11 and am relatively new to Nix, so please let me know if there's anything I'm doing incorrectly.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.23, NixOS, 23.05 (Stoat), 23.05.20230411.3fb8eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226346
