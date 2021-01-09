From: "kaii-zen" <kaii-zen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: Remove ambient systemctl dependency
Date: Sat, 09 Jan 2021 18:02:32 +0000
Message-ID: <108879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108879
X-GitHub-Login: kaii-zen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

We wanted to use `nixos-rebuild --target-host` to deploy NixOS configurations from a flake to remote NixOS machines.
However, this fails from both Darwin and non-systemd distros due to the code below which relies on an ambient systemctl being available:
```bash
# If the Nix daemon is running, then use it.  This allows us to use
# the latest Nix from Nixpkgs (below) for expression evaluation, while
# still using the old Nix (via the daemon) for actual store access.
# This matters if the new Nix in Nixpkgs has a schema change.  It
# would upgrade the schema, which should only happen once we actually
# switch to the new configuration.
# If --repair is given, don't try to use the Nix daemon, because the
# flag can only be used directly.
if [ -z "$repair" ] && systemctl show nix-daemon.socket nix-daemon.service | grep -q ActiveState=active; then
    export NIX_REMOTE=${NIX_REMOTE-daemon}
fi
```
As far as I could gather, the `NIX_REMOTE` environment variable is pretty much unnecessary nowadays (it's not even set in any of my environments, NixOS or otherwise) as nix uses other heuristics to determine whether to use the daemon or not. Simply removing this part seems to have resolved our issue without breaking anything else and this seems like a valid use-case.

###### Things done

Remove aforementioned par

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @manveru

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108879
base-commit: c63f0ffed8a0a4541ba9db4de9a7eba4494907f1
