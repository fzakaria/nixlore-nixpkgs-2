From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install-tools: init
Date: Wed, 12 May 2021 23:35:58 +0000
Message-ID: <122784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122784
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**Allow NixOS to be installed from a nix-shell.**
Doing so wasn't feasible before. Now it's just `nix-shell -p nixos-in[TAB]`.
Users can find it by themselves now and this change simplifies the manual as well.

Commit message:
The essential commands from the NixOS installer as a package

With this package, you get the commands like nixos-generate-config and
nixos-install that you would otherwise only find on a NixOS system, such
as an installer image.

This way, you can install NixOS using a machine that only has Nix.

It also includes the manpages, which are important because the commands
rely on those for providing --help.

###### Things done

I've tested this package by installing NixOS on a Hetzner machine via their rescue image.
Installing nix was needlessly complicated, but that's another topic. The first three lines shouldn't be necessary.
```shell
mkdir -m 0755 /nix && chown root /nix
groupadd nixbld
for i in `seq 1 32`; do useradd nixbld$i -G nixbld; done
curl -L https://nixos.org/nix/install | sh
. /root/.nix-profile/etc/profile.d/nix.sh
nix-shell -I nixpkgs=https://github.com/hercules-ci/nixpkgs/archive/nixpkgs-init-nixos-install-tools.tar.gz -p nixos-install-tools
```
Testing this installation method via a NixOS test is not quite feasible, because as far as I'm aware, we can't produce an image without these tools already baked in by NixOS.
I did include a simple test to make sure `--help` and therefore the manpages work.

-----

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122784
base-commit: 3d770c1aa563923be9c1dabc5b11963c0cb3f528
