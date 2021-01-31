From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] carla: fixed crash on launch "No module named 'PyQt5.sip'"
Date: Sun, 31 Jan 2021 22:43:12 +0000
Message-ID: <111503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111503
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently in master, Carla fails to launch with the error:
```
Traceback (most recent call last):
  File "/nix/store/s2k98gvi5p4srqsrspjyszdk9nh2w8r9-carla-2.2.0/share/carla/carla", line 23, in <module>
    from carla_host import *
  File "/nix/store/s2k98gvi5p4srqsrspjyszdk9nh2w8r9-carla-2.2.0/share/carla/carla_host.py", line 40, in <module>
    from PyQt5.QtCore import (
ModuleNotFoundError: No module named 'PyQt5.sip'
```
This failure was traced back to commit 6347fdf07101e636c4d79bb26f23b064b9d778d3 from #108041, thanks to `git bisect` (thank you for your existence).

After that, it was kind of a shot in the dark, I remembered that Python dependencies needed to be specified under "propagatedBuildInputs" and not "buildInputs". I am not sure why the python wrapping was missing `PyQt5_sip` and other things, but it should be fixed, now.

Also fixed `carla-database` since I noticed it wasn't properly wrapped.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111503
base-commit: ac6ac61e3f4255ec7ebd9fad36f410dddb0fde7a
