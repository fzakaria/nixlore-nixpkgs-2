From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.howdoi: 2.0.3 -> 2.0.4, fix build, init pythonPackages.keep @ 2.9
Date: Mon, 31 Aug 2020 14:41:13 +0000
Message-ID: <96839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96839
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Multiple things were stopping `howdoi` building following its recent bump. It had a new missing dependency `keep`, and its tests were broken.

So I've added `keep`, and tweaked some overly-strict requirements, but eventually had to disable `howdoi`'s tests as it looks like the author has not included the useful `page_cache` directory in the release tarball. The contents of this directory allow the tests to run without external network access. And the github repo isn't clearly tagged with release versions, so I didn't want to go that route. I did turn on `pythonImportsCheck` though, which is better than nothing.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96839
base-commit: 784e32ec1af8093664ebf8f9428e59a88a7ec8e8
