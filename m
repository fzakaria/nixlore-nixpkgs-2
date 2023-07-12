From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: temporal-cli lacks Hydra job for Darwin
Date: Wed, 12 Jul 2023 15:01:20 +0000
Message-ID: <243087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243087
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not strictly a build *failure*, but rather the lack of a build on Hydra at all.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build -j0 --builders '' nixpkgs/nixpkgs-23.05-darwin#temporal-cli`

### Build log

> error: unable to start any build; either increase '--max-jobs' or enable remote builds.

but expected this to be available in cache.nixos.org

### Additional context

- This does not occur on nixpkgs-22.11-darwin, as there is a [Hydra job for it there](https://hydra.nixos.org/job/nixpkgs/nixpkgs-22.11-darwin/temporal-cli.x86_64-darwin)
- There is no temporal-cli.x86_64-darwin or temporal-cli.aarch64-darwin job in Hydra nixpkgs-23.05-darwin or trunk
- My guess is it was introduced in f326911cb926d264d784186219f4608bf557170f, but I’m not sure why
- There are no apparent related [evaluation errors](https://hydra.nixos.org/eval/1797511#tabs-errors) (searched for “temporal-cli” and “tctl”)

### Notify maintainers

@aaronjheng 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243087
