From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cxxtest: build using python3
Date: Thu, 29 Apr 2021 17:33:31 +0000
Message-ID: <121179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121179
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is 2021 we should start moving everything to python3 :-)

I randomly saw this package on hydra and thought it might be a good candidate to port.

The project follows a very unique approach to supporting python3. The
python3 code is in a subdirectory of the python directory and the
setup.py changes into that directory during execution when python3 is
detected. This required changing a few directories in our build script
to match that layout.

Also the python package `ply` is now a dependency as they are using it
for parsing C++ code.

When reviewing this do not be confused by the first test result line
that says that zero tests have been ran. Tests are being executed in the
postCheck phase (after compiling the test binary).

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121179
base-commit: 0ad2f1e24e5f600df01b12972f73447737fc982e
