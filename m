From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beets: add extrafiles plugin
Date: Sun, 28 Jun 2020 23:25:00 +0000
Message-ID: <91745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91745
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Beets in nixpkgs includes a plugin for [`beets-copyartifacts`](https://github.com/sbarakat/beets-copyartifacts), however that plugin is no longer being maintained and the repo has been archived. They recommend moving to either [`beets-copyartifacts3`](https://github.com/adammillerio/beets-copyartifacts) (which I tried and had issues using, plus that repo has Github issues disabled) or [`beets-extrafiles`](https://github.com/Holzhaus/beets-extrafiles) (which is working for me on another computer with Arch).

Opening this as a draft, though, because I can't get it to actually run successfully after building:
```
./result/bin/beet 
Traceback (most recent call last):
  File "/nix/store/rjiwykpn4k76sw9frv2waslssh7874cn-beets-1.4.9/bin/.beet-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/rjiwykpn4k76sw9frv2waslssh7874cn-beets-1.4.9/lib/python3.8/site-packages/beets/ui/__init__.py", line 1266, in main
    _raw_main(args)
  File "/nix/store/rjiwykpn4k76sw9frv2waslssh7874cn-beets-1.4.9/lib/python3.8/site-packages/beets/ui/__init__.py", line 1249, in _raw_main
    subcommands, plugins, lib = _setup(options, lib)
  File "/nix/store/rjiwykpn4k76sw9frv2waslssh7874cn-beets-1.4.9/lib/python3.8/site-packages/beets/ui/__init__.py", line 1135, in _setup
    plugins = _load_plugins(config)
  File "/nix/store/rjiwykpn4k76sw9frv2waslssh7874cn-beets-1.4.9/lib/python3.8/site-packages/beets/ui/__init__.py", line 1114, in _load_plugins
    beetsplug.__path__ = paths + beetsplug.__path__
TypeError: can only concatenate list (not "_NamespacePath") to list
```
Side note: I can't figure out how to set `enableExtraFiles` to `true` via `nix-build`. I tried `nix-build -A beets --arg enableExtraFiles true` but it doesn't have any effect.

Any advice? @aszlig @domenkozar @pjones

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91745
base-commit: f3893d8b534dfb61472c09bd9c8a836599320e65
