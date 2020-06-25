From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] corerad: 0.2.6 -> 0.2.7
Date: Thu, 25 Jun 2020 02:14:00 +0000
Message-ID: <91458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91458
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New CoreRAD release, support for systemd readiness notification. See second commit for the unit change, and https://www.freedesktop.org/software/systemd/man/sd_notify.html#Description for documentation.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Binary builds, tests continue to pass.
```
$ ./result/bin/corerad -h
CoreRAD v0.2.7 BETA (2020-06-24)
flags:
  -c string
        path to configuration file (default "corerad.toml")
  -init
        write out a default configuration file to "corerad.toml" and exit
```
```
client: waiting for success: ping -c 1 fd00:dead:beef:dead::1
(0.02 seconds)
(7.85 seconds)
Verify SLAAC on client
client: waiting for success: rdisc6 -1 -r 10 eth1
(0.32 seconds)
client: waiting for success: ip -6 addr show dev eth1 | grep -q 'fd00:dead:beef:dead:'
(0.02 seconds)
client: must succeed: ip -6 addr show dev eth1
(0.00 seconds)
(0.34 seconds)
Verify HTTP debug server is configured
router: must succeed: curl localhost:9430/metrics
(0.05 seconds)
(0.05 seconds)
(8.35 seconds)
test script finished in 8.37s
cleaning up
killing client (pid 6)
killing router (pid 17)
(0.00 seconds)
/nix/store/b9s5ql4qsfqh69srjdpvry695cbzrbnr-vm-test-run-unnamed
```
/cc @jonringer @marsam per previous PRs (thank you again!)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91458
base-commit: cd555fdab23426a655746798bd6e253eb8c08bd0
