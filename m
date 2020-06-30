From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Apache Pulsar
Date: Tue, 30 Jun 2020 13:09:02 +0000
Message-ID: <91837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91837
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds support for the Apache Pulsar message bus in NixOS.  Running Pulsar involves 3 components - the Zookeeper, the Bookkeeper Bookie and the Pulsar Broker.  All component are distributed by Apache Pulsar together.

This PR:

* Adding the `pulsar` package (containing the official distribution of zookeeper, bookie and broker)
* Adds the `services.pulsar` module, made up of a zookeeper, bookie and broker systemd service
* Adds 2 nixos tests for common configurations:
  * A single-node setup, where zookeeper, bookie and broker run on the same machine
  * A more complex multi-node setup, with two bookkeepers (for data integrity) and all services on components machines

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91837
base-commit: 5abeb133debfc050efa03920b23b021553f1bd4f
