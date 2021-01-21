From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Thu, 21 Jan 2021 16:59:29 +0000
Message-ID: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR patches vapoursynth to allow specifying the plugin directory in an environment variable. This allows for a `withPlugins` interface to create a vapoursynth environment with the specified plugins.

###### Motivation for this change

Currently, there is no nice way for using vapoursynth with plugins. A workaround exists (https://github.com/NixOS/nixpkgs/pull/58859#issuecomment-479397341), but has its drawbacks (e.g. temporary usage with `nix run` or `nix-shell` does not work, it does not support multiple environments with different plugins etc.).

Since there is no upstream support for specifying a plugin directory other than in the global configuration file, I added the ability to load plugins from the directory specified in `VAPOURSYNTH_PLUGIN_PATH` as a patch. This is probably not the best option for implementing this, but my other idea (resolving the plugin path relative to the shared library at runtime) would require copying (instead of symlinking) the vapoursynth shared library so the plugin path can be found relative to it. That seemed even worse, so I chose the former option.

An example plugin environment can be built from the following expression: `vapoursynth.withPlugins [ vapoursynth-mvtools vapoursynth-editor ]`
This includes `vapoursynth-editor` as a plugin (even though it isn’t), since that way the plugin path also gets added to the wrapper of `vsedit`.

This also adds the `VAPOURSYNTH_PLUGIN_PATH` environment variable to the mpv wrapper when vapoursynth support is enabled. Example:
```nix
wrapMpv
  (mpv-unwrapped.override {
    vapoursynthSupport = true;
    vapoursynth = vapoursynth.withPlugins [
      vapoursynth-mvtools
    ];
  })
  { }
```
I’m open for suggestions, as I acknowledge that this solution is somewhat of a hack.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110365
base-commit: a8bd15b9f0d4839ecb7c5d7300310767d5771388
