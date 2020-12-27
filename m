From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] XMonad: configured recompile
Date: Sun, 27 Dec 2020 05:39:36 +0000
Message-ID: <107696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107696
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In `services.xserver.windowManager.xmonad`, the xmonad binary was only given the ability to recompile from a local config (e.g. ~/.xmonad/xmonad.hs) if the `config` option was left unset. There was no clean way to set `config` and maintain the ability to recompile from a local config, making it difficult to try out xmonad config changes without a nixos-rebuild.

Adding ghc with the necessary packages (xmonad, xmonad-contrib, etc.) to `environment.systemPackages`, is undesirable because it places both ghc and an _unconfigured_ xmonad on `PATH`:
```
$ ls -l $(which xmonad ghc)
lrwxrwxrwx ... /run/current-system/sw/bin/ghc -> /nix/store/...-ghc-8.10.2-with-packages/bin/ghc
lrwxrwxrwx ... /run/current-system/sw/bin/xmonad -> /nix/store/...-ghc-8.10.2-with-packages/bin/xmonad
```
The xmonad on `PATH` would differ from the one run by the NixOS module, and restarting xmonad would dump the user into the unconfigured version. If no local config was found, they'd be left in an unconfigured state.

###### Things done

Give xmonad runtime access to ghc even if the `config` option is set. This allows users to switch between the system config and a local config while avoiding the pitfalls of exposing ghc globally. (Additionally, include xmonad man page, which was previously only included if config was left unset.)

Since the xmonad on `PATH` is the same one run by the NixOS module, there's no danger a user will unwittingly restart into an unconfigured version, and because xmonad will refuse to recompile if no local config exists, there's no danger a user will unwittingly recompile into an unconfigured version.
___

If a local config exists, the recompile/restart behavior depends on two factors:
- which entry point is used
  * `XMonad.xmonad` (default)
  * `XMonad.launch` (recommended in "config" option description)
- what operation is triggered (i.e. via mod+q)
  * `spawn "xmonad --recompile && xmonad --restart"` (default)
  * `restart "xmonad" True`
  * custom function

If the default `XMonad.xmonad` entrypoint and default mod+q operation are used, hitting mod+q will compile and exec the local config, which will remain in use until next time the display manager is restarted.

If the entrypoint is changed to `XMonad.launch` and mod+q bound to `restart "xmonad" True`, hitting mod+q will restart from the system config. Another key can be bound to a custom function, e.g. `compileRestart` as show in the "config" option example, to compile and exec a local config. The user can use these two keys to switch between the system and local config at will.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107696
base-commit: 80935d6fedd77eaa638fde506efb720782e76d46
