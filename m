From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.ipympl: fix build
Date: Thu, 08 Apr 2021 15:01:45 +0000
Message-ID: <118820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118820
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

EDIT: The package had already been upgraded in staging but the build was broken. This PR fixes that.

This update fixes matplotlib widget compatibility issues with JupyterLab 3

To test, launch Jupyter Lab with matplotlib:
```sh
nix-shell -p "(python3.withPackages (ps: with ps; [ jupyterlab matplotlib ipykernel ipympl ]))" --run jupyter-lab
```
In the Jupyter Lab, open a Python notebook and execute the following cell:
```python
%matplotlib widget
import matplotlib.pyplot as plt
plt.plot([1,2,4,8,16])
```
Without this upgrade, the plot won't show up.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/118820
base-commit: 625ce6c7f66c0b2ccae30f95cdd9e48feed8561c
