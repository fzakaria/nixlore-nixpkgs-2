From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rclone: build with 'cmount' support
Date: Sun, 21 Mar 2021 14:03:05 +0000
Message-ID: <117119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117119
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`rclone cmount` provides the same functionality as `rclone mount`. They both provide FUSE integration, but `cmount` is backed by libfuse while `mount` is backed by a pure go reimplementation of libfuse.

`cmount` support is required for continued support for FUSE on macOS because the traditional `rclone mount` is [no longer supported for macOS][1]. Although `rclone mount` would work on macOS with recent versions of rclone, it's aliased to `rclone cmount`.

This change is not strictly required for Linux, but it still has its merits. According to the upstream maintainer, the libfuse implementation is "[a bit more compatible and reliable][2]" than the go implementation. Taking this into account, I've also enabled `cmount` support on Linux by default.

[1]: https://github.com/rclone/rclone/issues/4393
[2]: https://github.com/restic/restic/issues/3096#issuecomment-727215997

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117119
base-commit: 10ffa4bf0a90443eee2bfc88071450343a66c98f
