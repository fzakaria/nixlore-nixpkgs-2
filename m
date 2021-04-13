From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] probe-run: init at 0.2.1
Date: Tue, 13 Apr 2021 04:47:49 +0000
Message-ID: <119287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119287
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Introduce the [Knurling-rs](https://knurling.ferrous-systems.com/tools/) tool [`probe-run`](https://github.com/knurling-rs/probe-run).

You can read about `probe-run`'s use in the [announcement post](https://ferrous-systems.com/blog/probe-run/).

You can run this package and see the help with:
```sh
$ nix run .#probe-run
error: The following required arguments were not provided:
    <ELF>
    --chip <chip>

USAGE:
    probe-run [FLAGS] [OPTIONS] <ELF> --chip <chip> [REST]...

For more information try --help                                                                                                                                                                       
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119287
base-commit: 46ccfdfc0656734563097b3f84aab9933a0e3279
