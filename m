From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild should enable flakes automatically when /etc/nixos/flake.nix is found
Date: Thu, 14 Jul 2022 12:25:16 +0000
Message-ID: <181471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181471
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-rebuild` cannot build a system flake in a system with flakes disabled unless explicitly passed the `--flake` option.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a flake-less NixOS.
2. Create a system flake in `/root/os-flake`.
3. Link it: `ln -s /root/os-flake/flake.nix /etc/nixos`
4. Run `nixos-rebuild build`

Error:
```
building the system configuration...
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
```
OK, if you do that and try with this, it will fail too:
```sh
# nixos-rebuild build --extra-experimental-features "nix-command flakes"
/run/current-system/sw/bin/nixos-rebuild: unknown option `--extra-experimental-features'
```
### Expected behavior
As NixOS detected `/etc/nixos/flake.nix` file, it should enable flakes support automatically.

### Additional context
Workaround:
```sh
nixos-rebuild build --flake /root/os-flake
```
### Notify maintainers

@Profpatsch

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.05 (Quokka), 22.05.1604.cf034a867e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
@moduon MT-904

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181471
