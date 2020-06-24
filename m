From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/restic: Add rclone options
Date: Wed, 24 Jun 2020 17:26:55 +0000
Message-ID: <91424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Restic provides the ability to backup to rclone remotes, but options to specify rclone configuration for restic are not available here. Rclone allows global options (bandwidth limits, use checksums, etc.) to be set via environment variables, and remote-specific config to be set via either environment variables or a config file, the latter of which takes precedence.

I'm adding 3 new options to the restic module here, `rcloneOptions`, `rcloneConfig`, and `rcloneConfigFile`, which allows the user to specify the above options respectively.

I also modified the existing restic test to backup to a new local repository just using rclone. It backs up the exact same stuff in the same way. Unfortunately I can't actually run this test because I'm running into a weird kernel panic error no matter what test I run. If someone could either help me diagnose this error (here is the [log](http://ix.io/2q4f/), the error seems to happen at line 366) or just run the `restic.nix` test themselves, I'd be grateful.

I do know that this works: I tested it on my own config with a OneDrive rclone remote, which produces the exact same systemd service file.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91424
base-commit: dae2a58e6180d88af4ed44803c48218c0a187146
