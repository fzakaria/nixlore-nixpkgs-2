From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 07 Jun 2020 22:33:23 +0000
Message-ID: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Google's Android repos duplicate package names. See #86043, #95512, #95805, and possibly others. Additionally, androidenv is unusable for building apps if you just export the tools in the environment to a shell.nix due to an `android-sdk-license` file not existing. See #23910.

Rewrite the generator script in Ruby/Nokogiri (as opposed to xsltproc) as it is easier to munge Google's repo XML the way we need. Commit a "repo.json" to the repository that is overridable as a parameter of composeAndroidPackages. Split generate.sh into fetchrepo.sh and mkrepo.sh for fetching the repo and writing out repo.json from the fetched repo XMLs respectively.

Add extraLicenses as a parameter of composeAndroidPackages.

Add repoJson and repoXmls as parameters of composeAndroidPackages. If repoJson is provided, androidenv will read the repo definitions from the specified JSON file.

If repoXmls are provided, androidenv will use the new generator script to build repoJson as a derivation.

Example shell.nix is now provided in examples/.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Possibly closes: #78623 #96205 #95512 #86043 #72220 #23910

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89775
base-commit: 80677f372f0089b0a1352134af56e38a7f653358
