From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nix-direnv_in_the_nixos-21.11_channel_doesn=E2=80=99t_work_with?= =?utf-8?q?_flakes?=
Date: Tue, 30 Nov 2021 04:09:22 +0000
Message-ID: <147974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147974
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

nix-direnv was updated in #145236 to assume that `nix` is 2.4, but that is no longer true after #147511 was merged. This causes `.envrc` files with `use flake` to fail to active the `devShell`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make sure your system is running NixOS 21.11 or is nix-darwin following the nixos-21.11 channel;
2. `git clone https://github.com/reckenrode/verify-archive.git` (or any project with a flake); and
3. `cd verify-archive && direnv allow`.

### Expected behavior
The `devShell` specified in the flake is activated.

### Screenshots
```console
reckenrode@dyrstelice ~/D/verify-archive (main)> direnv allow
direnv: loading ~/Developer/verify-archive/.envrc
direnv: using flake
error: 'print-dev-env' is not a recognised command
Try '/nix/store/sbf432gsiw41ri4nqgrnxhvhbb9gidx4-nix-2.3.16/bin/nix --help' for more information.
error: 'flake' is not a recognised command
Try '/nix/store/sbf432gsiw41ri4nqgrnxhvhbb9gidx4-nix-2.3.16/bin/nix --help' for more information.
direnv: renewed cache
direnv: export ~XDG_DATA_DIRS
```

### Additional context
Overriding `nix` in an overlay with `nix_2_4` allows the flake to activate the `devShell` as expected.

### Notify maintainers

@Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
reckenrode@dyrstelice ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nix-direnv
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147974
