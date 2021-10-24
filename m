From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: migrating to flakes: `nixos-rebuild switch` can produce a broken system
Date: Sun, 24 Oct 2021 16:47:18 +0000
Message-ID: <142759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142759
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when migrating `/etc/nixos` to flakes, `nixos-rebuild switch` can produce a broken system


### Reproduce

```nix
# /etc/nixos/configuration.nix
{
  /* this was missing in my config
  nix.package = pkgs.nixUnstable;
  */

  nix.extraOptions = ''
    experimental-features = nix-command flakes
    keep-outputs = true
    keep-derivations = true
  '';
}
```

```
nixos-rebuild switch --flake .#$(hostname)
```

now the system is broken:

```console
[user@system:~]$ nixos-rebuild switch --flake .#$(hostname)
error: unrecognised flag '--extra-experimental-features'
Try 'nix --help' for more information.

[user@system:~]$ nixos-rebuild switch --rollback
error: 'flake' is not a recognised command
Try 'nix --help' for more information.
```

~~now trying to reboot ... wish me luck~~
fixed by rebooting to an older version

### Expected
the first `nixos-rebuild` should refuse to build the broken config

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: unknown setting 'experimental-features'
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13
```

^^

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142759
