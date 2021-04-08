From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.ipywidgets: 7.5.1 -> 7.6.3
Date: Thu, 08 Apr 2021 16:09:25 +0000
Message-ID: <118825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118825
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This upgrade fixes a compatibility issue between Jupyter Lab 3 and ipywidgets. One new package needed to be added too as that was a new dependency.

To test, launch Jupyter Lab:
```bash
nix-shell -p "python3.withPackages (ps: with ps; [ jupyterlab ipywidgets ])" --run "jupyter lab"
```
In Jupyter Lab, open a Python notebook and execute the following cell:
```python
import ipywidgets as widgets
widgets.IntSlider()
```
With this PR, a working slider appears. Without this PR, there's no slider widget.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118825
base-commit: 71433ce8231042719354c350aa833ba6209d5ca5
