From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nixos-rebuild build" does not leave a result link when building flakes' system configs
Date: Sun, 30 May 2021 18:32:48 +0000
Message-ID: <124987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124987
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nixos-rebuild build --flake /path` no longer leaves a `result` link around.

**To Reproduce**
1. Use a flake-enabled nixos install (set `experimental-features = nix-command flakes`, use `nixUnstable`)
2. `git clone https://github.com/colemickens/nixos-flake-example.git && cd nixos-flake-example` (or any other flake with a nixos configuration!)
3. (optional) `nix flake update` to save some time/space
4. `nixos-rebuild build --flake .#mysystem`

**Expected behavior**

After the build completes successfully, no `./result` link is left in the current directory, as `nixos-rebuild --help` documents for the build subcommand

**Additional context**

I am not _really_ excited to  use the `result` symlink, but I need to refer to the resulting closure somehow. I would be just as happy if nixos-rebuild printed the store path of the built closure (or if it took a `--no-out-link` parameter, like `nix-build` does)!

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.32, NixOS, 21.11.20210526.84aa237 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-20.09.2331.7d57790bc12"`
 - nixpkgs: `/nix/store/xjca9d1d5l7zf6yn6x4qpwi0ba95q7js-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: []
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124987
