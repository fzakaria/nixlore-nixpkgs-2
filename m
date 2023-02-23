From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `--target-host` to `nixos-generate-config` and `nixos-install`
Date: Thu, 23 Feb 2023 19:04:21 +0000
Message-ID: <217891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217891
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Adding a `--target-host` option (like `nixos-rebuild` has) to these tools will make remote installations much easier, and allows ad hoc installation on lightweight hardware that may not be big enough to evaluate its config.

Example work flow:

1. Write an installer image and boot it on the target host
2. Prepare and mount the file systems
3. `nixos-generate-config --target-host HOST --root /mnt --dir .`
    - connects with ssh to `HOST`
    - runs the local copy of `nixos-generate-config` with `--root /mnt --dir $tmp`
    - copies the files back to the local directory from `--dir`. `--dir` is mandatory when `--target-host` is specified
4. Write a flake locally to import that `configuration.nix` into `nixosConfigurations.host`
5. `nixos-install --target-host HOST --root /mnt --flake .#host`
    - builds the configuration locally
    - copies a closure including `nixos-install` script. `nixos-install` need not be part of `toplevel` for this to work!
    - invokes the installation process over `ssh`

Nice to have:
 - run the installation in `tmux` or `screen`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217891
