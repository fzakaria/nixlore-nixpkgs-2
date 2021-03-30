From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.09] python3Packages.pillow: add patches for multiple vulnerabilities
Date: Tue, 30 Mar 2021 19:04:17 +0000
Message-ID: <118097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118097
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2021-25289
https://nvd.nist.gov/vuln/detail/CVE-2021-25290
https://nvd.nist.gov/vuln/detail/CVE-2021-25291
https://nvd.nist.gov/vuln/detail/CVE-2021-25292
https://nvd.nist.gov/vuln/detail/CVE-2021-25293
https://nvd.nist.gov/vuln/detail/CVE-2021-27921
https://nvd.nist.gov/vuln/detail/CVE-2021-27922
https://nvd.nist.gov/vuln/detail/CVE-2021-27923

This is verging on the ridiculous. But I invite you to review the patches and apply your own judgement.

All I can say in favour of this:

 - It builds.
 - All existing tests pass.
 - The new included tests covering the addressed issues all pass.
 - Most changes are made to a single, seemingly quite self-contained file format module (none of which have had a lot of other work since 7.2.0)

Against this:

 - Is it all a patch too far? There's only so far I can realistically review this patch series for problems. The biggest risk I can imagine is there being changes to core data structures which these fixes expect. However the core structures don't look to have been touched much between 7.2.0 -> 8.1.2, the main work in this time appearing to be on the various drawing routines and dropping supported python versions.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118097
base-commit: 4d12ddff3f9f5e5a807f5c13cc8a1cf37c5b7aa0
