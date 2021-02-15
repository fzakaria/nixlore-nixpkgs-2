From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] maestral-gui: 1.3.1 -> 1.4.2
Date: Mon, 15 Feb 2021 16:26:05 +0000
Message-ID: <113211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113211
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream maestral update, with updated dependency bounds.

Most have been fixed by updating the package version in nixpkgs, but if I update `keyring` to `22.0.1`, I get issues with the `poetry` package which has a very nasty cascade effect, so I modified the existing overrides instead.

I've changed `markdown-pp` to Python3 because otherwise I get problems with the new watchdog version. It seems to work for me and as far as I can see Python3 is supported. @zgrannan

@peterhoeg Are you still using this / does it work for you?
```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev maestral-1.4"
[...]
97 packages updated:
archivy aws-sam-cli buildbot coconut coconut coconut coconut datasette devpi-client devpi-server hovercraft maestral (1.3.1 → 1.4.1) maestral-gui (1.3.1 → 1.4.0) MarkdownPP OctoPrint pympress python3.7-buildbot python3.7-cornice python3.7-datasette python3.7-deform python3.7-easywatch python3.7-hupper python3.7-labelbox python3.7-lektor python37Packages.maestral (1.3.1 → 1.4.1) python3.7-ndjson python3.7-Nikola python3.7-pypugjs python3.7-pyramid python3.7-pyramid_beaker python3.7-pyramid_chameleon python3.7-pyramid_exclog python3.7-pyramid_hawkauth python3.7-pyramid_jinja2 python3.7-pyramid_mako python3.7-pyramid_multiauth python3.7-pytest-watch python3.7-python3.7-buildbot python3.7-python3.7-buildbot python3.7-spyder python3.7-staticjinja python37Packages.survey (3.1.1 → 3.4.2) python37Packages.watchdog (1.0.2 → 2.0.0) python37Packages.wrapio (0.3.8 → 1.0.0) python3.8-buildbot python3.8-buildbot python3.8-buildbot python3.8-cornice python3.8-datasette python3.8-deform python3.8-easywatch python3.8-hupper python3.8-labelbox python3.8-lektor python38Packages.maestral (1.3.1 → 1.4.1) python3.8-ndjson python3.8-Nikola python3.8-pypugjs python3.8-pyramid python3.8-pyramid_beaker python3.8-pyramid_chameleon python3.8-pyramid_exclog python3.8-pyramid_hawkauth python3.8-pyramid_jinja2 python3.8-pyramid_mako python3.8-pyramid_multiauth python3.8-pytest-watch python3.8-python3.8-buildbot python3.8-python3.8-buildbot python3.8-spyder python3.8-staticjinja python38Packages.survey (3.1.1 → 3.4.2) python38Packages.watchdog (1.0.2 → 2.0.0) python38Packages.wrapio (0.3.8 → 1.0.0) python3.9-cornice python3.9-deform python3.9-easywatch python3.9-hupper python3.9-lektor python3.9-Nikola python3.9-pypugjs python3.9-pyramid python3.9-pyramid_beaker python3.9-pyramid_chameleon python3.9-pyramid_exclog python3.9-pyramid_hawkauth python3.9-pyramid_jinja2 python3.9-pyramid_mako python3.9-pyramid_multiauth python3.9-pytest-watch python39Packages.survey (3.1.1 → 3.4.2) python39Packages.watchdog (1.0.2 → 2.0.0) python39Packages.wrapio (0.3.8 → 1.0.0) spyder staticjinja streamlit topydo
[...]
92 packages built:
archivy aws-sam-cli buildbot buildbot-full buildbot-ui coconut datasette devpi-client devpi-server hovercraft maestral maestral-gui markdown-pp octoprint pympress python37Packages.Nikola python37Packages.buildbot python37Packages.buildbot-full python37Packages.buildbot-ui python37Packages.coconut python37Packages.cornice python37Packages.datasette python37Packages.deform python37Packages.desktop-notifier python37Packages.easywatch python37Packages.hupper python37Packages.labelbox python37Packages.lektor python37Packages.maestral python37Packages.ndjson python37Packages.pypugjs python37Packages.pyramid python37Packages.pyramid_beaker python37Packages.pyramid_chameleon python37Packages.pyramid_exclog python37Packages.pyramid_hawkauth python37Packages.pyramid_jinja2 python37Packages.pyramid_mako python37Packages.pyramid_multiauth python37Packages.pytest-watch python37Packages.spyder python37Packages.staticjinja python37Packages.survey python37Packages.watchdog python37Packages.wrapio python38Packages.Nikola python38Packages.cornice python38Packages.deform python38Packages.desktop-notifier python38Packages.easywatch python38Packages.hupper python38Packages.labelbox python38Packages.lektor python38Packages.ndjson python38Packages.pypugjs python38Packages.pyramid python38Packages.pyramid_beaker python38Packages.pyramid_chameleon python38Packages.pyramid_exclog python38Packages.pyramid_hawkauth python38Packages.pyramid_jinja2 python38Packages.pyramid_mako python38Packages.pyramid_multiauth python38Packages.pytest-watch spyder staticjinja python38Packages.survey python38Packages.watchdog python38Packages.wrapio python39Packages.Nikola python39Packages.coconut python39Packages.cornice python39Packages.deform python39Packages.desktop-notifier python39Packages.easywatch python39Packages.hupper python39Packages.lektor python39Packages.pypugjs python39Packages.pyramid python39Packages.pyramid_beaker python39Packages.pyramid_chameleon python39Packages.pyramid_exclog python39Packages.pyramid_hawkauth python39Packages.pyramid_jinja2 python39Packages.pyramid_mako python39Packages.pyramid_multiauth python39Packages.pytest-watch python39Packages.survey python39Packages.watchdog python39Packages.wrapio streamlit topydo
```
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113211
base-commit: 185c8d27131385a7f6f32da71116f6608906f894
