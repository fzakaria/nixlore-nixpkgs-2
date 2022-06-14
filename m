From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-generate-config` does not set `nixpkgs.system` (purity, flakes)
Date: Tue, 14 Jun 2022 16:54:22 +0000
Message-ID: <177664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177664
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Observing that
 - We try to avoid `currentSystem` these days.
 - The CPU platform is part of the hardware

it would seem logical to set `nixpkgs.system` in `hardware-configuration.nix`.


### Steps To Reproduce
Steps to reproduce the behavior:
1. apply https://github.com/NixOS/nixpkgs/pull/177012
2. write a flake with `nixosSystem { modules = [ ./configuration.nix ./hardware-configuration.nix ]; }`
3. :boom:


### Expected behavior

`hardware-configuration.nix` records the `system`.


### Additional context

I tried to perl, but I can't. I was almost there.

`nixos-generate-config.pl`:
```perl

# nixpkgs.system
my ($status, @systemLines) = runCommand("nix-instantiate --impure --eval --expr builtins.currentSystem");
if ($status != 0 || join("", @systemLines) =~ /error/) {
    die "Failed to retrieve current system type from nix.\n";
}
my $system = chomp(@systemLines[0]);
push @attrs, "nixpkgs.system = lib.mkDefault $system;";
```

It generates the following, if you would believe it.

```
  nixpkgs.system = lib.mkDefault 1;
```

### Notify maintainers

Many people maintain NixOS. I know @grahamc knows perl.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177664
