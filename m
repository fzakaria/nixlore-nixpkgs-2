From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu-ga: add statedir option
Date: Fri, 12 Feb 2021 08:44:06 +0000
Message-ID: <112873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112873
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Presently, starting qemu guest agent fails with the following error:
```
Feb 12 14:07:50 desktop systemd[1]: Started Run the QEMU Guest Agent.
Feb 12 14:07:50 desktop qemu-ga[21931]: 1613119070.843292: critical: failed to write persistent state to /nix/store/p9nsjv5yw25h2bys7dqxzrcs9hsj21nh-qemu-5.1.0-ga/bin/../var/run/qga.state: Failed to create file “/nix/store/p9nsjv5yw25h2bys7dqxzrcs9hsj21nh-qemu-5.1.0-ga/bin/../var/run/qga.state.N6IVY0”: No such file or directory
Feb 12 14:07:50 desktop qemu-ga[21931]: 1613119070.843309: critical: unable to create state file at path /nix/store/p9nsjv5yw25h2bys7dqxzrcs9hsj21nh-qemu-5.1.0-ga/bin/../var/run/qga.state
Feb 12 14:07:50 desktop qemu-ga[21931]: 1613119070.843314: critical: failed to load persistent state
Feb 12 14:07:50 desktop qemu-ga[21931]: 1613119070.843318: critical: error initializing guest agent
```
`qemu-ga --help` shows the reason for this
```
-t, --statedir    specify dir to store state information (absolute paths only, default is /nix/store/p9nsjv5yw25h2bys7dqxzrcs9hsj21nh-qemu-5.1.0-ga/bin/../var/run)
```
Adding a writable path as `--statedir` to the ExecStart command solves this issue.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/112873
base-commit: c1b9e4c85294a7dd4dc7de5818130f4ac0f83b4a
