From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Mon, 20 Sep 2021 19:24:30 +0000
Message-ID: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nix.daemonNiceLevel` options allows for setting the nice level of the
Nix daemon process. On a modern Linux kernel with group scheduling the
nice level only affects threads relative to other threads in the same
task group (see `sched(7)`). Therefore this option has not the effect one
might expect.

The options `daemonCPUSchedPolicy`, `daemonCPUSchedPriority`,
`daemonIOSchedClass` are introduced and the `daemonIONiceLevel` option
renamed to `daemonIOSchedPrority` for consistency. These options allow for
more effective control over CPU and I/O scheduling.

Instead of setting `daemonNiceLevel` to a high value to increase the
responsiveness of an interactive system during builds -- which would not
have the desired effect, as described above -- one could set both
`daemonCPUSchedPolicy` and `daemonIOSchedClass` to idle.

###### Motivation for this change

Heavy build jobs can affect other tasks on a system and reduce responsiveness during interactive use.

The `daemonNiceLevel` option is not particularly useful to mitigate this problem on recent Linux kernels, because with group scheduling the nice level of a thread only affects scheduling relative to other threads in the same task group.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138741
base-commit: 478cfa6f4bec2ee1fb7df8ef38e3b80cbbdcecc5
