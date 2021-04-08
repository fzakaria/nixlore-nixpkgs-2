From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Thu, 08 Apr 2021 21:03:55 +0000
Message-ID: <118854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The primary motivation is... that pyobjc doesn't actually build at master.

(this is my third attempt at this PR, the first time was targeted as master, the second time I based on staging but accidentally PRed against master, and _this_ time everything will go swimmingly)

Below follows the commit message for python3Packages.pyobjc, but the individual commits have pretty lengthy commit messages that explain the rationale behind each of them.

    At the same time, this actually fixes the build so it works at all; previously
    it was both disabled on Python 3, and not working on Python 2.7.

    pyobjc actually consists of a bunch of sub-modules (one for each wrapped
    framework, give-or-take). For parallelising the build at maximum efficiency, as
    well as allowing subpackages to select only the pyobjc dependencies which they
    actually need, we package each of the submodules individually, rather than
    pyobjc as a single coherent unit.

    To make this easier, we use the GitHub src archive, and patch it once upfront,
    which means we only need to move a single src pointer as we update (rather than
    fetching from PyPI, which would entail having separate fetch directives for
    each submodule).

    Additional packaging notes:
    * A lot of the exposed APIs are SDK-version-dependent, and nixpkgs takes great
      pains to expose separate frameworks from the SDK separately. In order for
      this to work, we patch out all the SDK version checks to instead use an
      environment variable with the macOS version, which we fix at 10.12 (which is,
      as of writing, the SDK version used).
    * LaunchServices just appears to be broken, and this breaks importing the
      entire CoreServices module. That's patched too.
    * iTunesLibrary is not actually a core macOS framework, but is usually provided
      in pyobjc. I don't want to delve into figuring out how to expose it properly
      as a framework, so for the purposes of getting a basic package up for review
      I've just dropped it.
    * Given the large number of frameworks that are needed it's impractical to
      separately provide these as arguments to pyobjc, so the entire frameworks
      attrset is provided as an argument instead.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118854
base-commit: 625ce6c7f66c0b2ccae30f95cdd9e48feed8561c
