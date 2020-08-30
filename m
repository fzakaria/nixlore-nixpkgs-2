From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tor: Add option to tor service for package
Date: Sun, 30 Aug 2020 17:53:24 +0000
Message-ID: <96686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96686
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently the nixos module for running tor uses pkgs.tor to run the service. As a user I would like to be able to run the latest version of tor for my relay. I was able to accomplish this by overriding tor in nixpkgs like so:

```
  nixpkgs.config = {
    packageOverrides = pkgs: let self = pkgs; in with self; rec {
      tor = unstable.pkgs.tor;
    };
  };
```

But I would like to be able to not overwrite tor in this way and simply tell the service which package I want it to use. This is something many other modules allow. I could then replace the above with:

```
   services.tor = {
     enable = true;
     package = unstable.pkgs.tor;
   };
```
###### Things done


- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96686
base-commit: 4d851ae78ff50645c73dc54f339562c039d0cccd
