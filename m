From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jellyfin-mpv-shim: 1.4.2 -> 1.5.11
Date: Wed, 01 Jul 2020 11:54:02 +0000
Message-ID: <91935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91935
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to lastest release. Upstream does provide a "desktop" client which needs additional packages which i am currently not able to package - so i just updated the basic mpv-shim.

Also updated the `python-mpv-jsonipc` and `jellyfin-apiclient-python` to the latest version (at least 1.1.9 / 1.5.1 required by mpv-shim).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
6 packages updated:
jellyfin-mpv-shim (1.4.2 → 1.5.11) plex-mpv-shim python37Packages.jellyfin-apiclient-python (1.4.0 → 1.5.1) python37Packages.python-mpv-jsonipc (1.1.8 → 1.1.11) python38Packages.jellyfin-apiclient-python (1.4.0 → 1.5.1) python38Packages.python-mpv-jsonipc (1.1.8 → 1.1.11)

6 packages built:
jellyfin-mpv-shim plex-mpv-shim python37Packages.jellyfin-apiclient-python python37Packages.python-mpv-jsonipc python38Packages.jellyfin-apiclient-python python38Packages.python-mpv-jsonipc
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/087c4jsh4gxn006qj1f0f2nhiygf3w92-python3.8-python-mpv-jsonipc-1.1.8	  119876632
/nix/store/sqj9rqag2lvqx4wjl81svyyf0sjzyb60-python3.8-jellyfin-apiclient-python-1.4.0	  119620968
/nix/store/3w4kif2r8fflj2jn1znrpihannp6mfiz-jellyfin-mpv-shim-1.4.2	  365533408

/nix/store/sv60yr02phy4wdvm2sjlcn97cy7nw8dg-python3.8-python-mpv-jsonipc-1.1.11	  119854704
/nix/store/5s6qd6fg0zrdq3cx4vhxcwb294kz97cg-python3.8-jellyfin-apiclient-python-1.5.1	  119620960
/nix/store/rnp107rfcs3rqvxfi06qf0xfbrdx0mky-jellyfin-mpv-shim-1.5.11	  365598440
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91935
base-commit: e6b2930cf645b0d78d654d294bcdc5611366f86b
