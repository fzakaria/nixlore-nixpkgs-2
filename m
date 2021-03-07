From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] kodiPlugins: import addons from kodi repositories
Date: Sun, 07 Mar 2021 19:51:29 +0000
Message-ID: <115355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115355
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It is difficult to package `kodi` plugins because of the dependencies that most come with. This PR aims to improve the situation by automatically importing every plugin from the `kodi` repository that we reasonably can automatically import.

I'm not sure if this PR is a good idea or not:
- this adds over 1,000 packages to `nixpkgs`
- not all `kodi` plugins can be packaged for `nixpkgs` because some plugins require read/write access to other plugins source code at runtime... see `kodiPlugins.skin-arctic-zephyr-mod` which I have packages as an example as such (hint: the plugin crashes on startup)
- plenty of other reasons :man_shrugging:

On the plus side this allows you to create an instance of `kodi` with plugins that won't get mangled by other `kodi` plugins, and can avoid the headache of having to manually create custom `kodi` builds, which I'm in the habit of doing every 6 months or so. In other words this PR has high value to me... but maybe only me :man_shrugging:

**This PR is heavily work in progress and I'm looking for feedback on whether this even belongs in `nixpkgs` or not**

ping @spiderbit @tyrion

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115355
base-commit: f39798eb72999d7533032bf1b478ed3db845b1d7
