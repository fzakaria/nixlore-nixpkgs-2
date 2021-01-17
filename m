From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/snapper: improve config example
Date: Sun, 17 Jan 2021 08:47:29 +0000
Message-ID: <109607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109607
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In the default snapper module configuration we have timers for creating and deleting snapper snapshots, and it looks like if we just create configs with correct mountpoints we will get automatic snapshots. This either used to be true, or seems to be only true on Archlinux according to their wiki: https://wiki.archlinux.org/index.php/Snapper#Enable/disable , "If you have a cron daemon, this feature should start automatically. To disable it, edit the configuration file corresponding with the subvolume you do not want to have this feature and set TIMELINE_CREATE=no"). It is not true on current NixOS.

Options TIMELINE_CREATE and TIMELINE_CLEANUP are set to "no" by default (according to snapper-configs(5)), so just providing configs won't be enough for having automatic backups, which are the main use case for snapper. It is especially important to have it in our docs, as on other linux distributions you would use `snapper create-config` to generate configs for partitions, and you'd see that TIMELINE_CREATE and TIMELINE_CLEANUP are set to no. Also, my guess is that it might be set to no by default purely for safety reasons in regular distros, so that the config won't be actioned upon until the user finishes customizing it.

###### Things done

Added TIMELINE_CREATE=yes and TIMELINE_CLEANUP=yes into snapper service config example.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109607
base-commit: 62903dfc86815e02e9f4a9ce3d12b942f01a6f52
