From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovide: Build fails in Flake
Date: Tue, 10 Aug 2021 18:57:14 +0000
Message-ID: <133409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133409
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building using Flakes, Neovide fails to build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable [Flakes](https://nixos.wiki/wiki/flakes)
2. Run the command `nix build nixpkgs#neovide`
3. See build failure

### Expected behavior
A successful build of Neovide

### Screenshots
![Screenshot_20210810_115153](https://user-images.githubusercontent.com/36283171/128918226-fbe8e1b9-31c3-4f2e-95d4-9f11f463bcd6.png)
![image](https://user-images.githubusercontent.com/36283171/128918382-f82abb22-8ce1-4c0f-9fdb-7bf8a68f4aea.png)

### Additional context
I suspect this is caused by running in pure evaluation mode, as it builds fine using the legacy commands.

### Notify maintainers
@ck3d 

### Metadata
```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11pre304909.d0044b0e7d5 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"home-manager, nixos-21.11pre304909.d0044b0e7d5"`
 - channels(enderger): `"home-manager, nixos-21.11pre307874.740ecbc1627"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - neovide
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133409
