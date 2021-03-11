From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] kodi: plugins cleanup
Date: Thu, 11 Mar 2021 01:30:57 +0000
Message-ID: <115871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115871
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- `kodiPlugins` holds more than just plugins for `kodi`... it also holds addons (which is a superset of plugins) and packages (like `kodi-platform`), so rename accordingly.
- rename `kodiPlugins.kodiWithPlugins` to be more consistent with the rest of nixpkgs, and additionally fix so plugins (packages) work properly with other variants of `kodi` (like `kodi-wayland`).
- get rid of `config.kodi.*` options as this was confusing and undocumented, replace with simpler `kodi.withPackages` mechanism which should be familiar to many users of nix

Example usage:
```
environment.systemPackages = with pkgs; [
  (kodi.withPackages (p: with p; [ inputstream-adaptive vfs-sftp ]))
];
```
**WHY?** As I mentioned in https://github.com/NixOS/nixpkgs/pull/115355 I would like to start including more addons for `kodi` in our repositories so I can have a more declarative `kodi`. This PR starts to cleanup the addon (plugin) situation for `kodi`.

**TODO:**
- [x] Release notes.

###### Things done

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115871
base-commit: c0a09eb740c90b5e73303d72dcfccc041473b768
