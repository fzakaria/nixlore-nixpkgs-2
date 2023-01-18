From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sage: staging-next 2023-01-05 upgrade fixes
Date: Wed, 18 Jan 2023 13:10:20 +0000
Message-ID: <211390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211390
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The last staging-next merge (#209180) caused a few test failures on Sage:

* Matplotlib was upgraded to version 3.6. We import upstream patches (https://git.sagemath.org/sage.git/patch?id2=9.8.beta2&id=5501e0de0dca1cff0355326dd42bd8c7e5749568 and https://git.sagemath.org/sage.git/patch?id2=9.8.beta4&id=64589686c261d33e6b5aff2589bcae8af004bcc6) and delete now-upstreamed patch from #189776.
* Sphinx was upgraded to 5.3.0. We import https://git.sagemath.org/sage.git/patch?id2=9.8.beta1&id=8f8af65e54d3a9962cfab40f15dc23f4e955b43f. There is a separate trac ticket to sync sage_autodoc with upstream autodoc (https://trac.sagemath.org/ticket/34730), but I think we can wait for Sage 9.8 to get that one.
* ipywidgets was also upgraded to 8.0.4 and is now throwing a deprecation warning, which I reported as https://github.com/jupyter-widgets/ipywidgets/issues/3669. I have papered over it for the time being, but I will import an upstream patch from ipywidgets as soon as it is available.

More detail on the last point: Some deprecation notices weren't being reported due to an upstream bug fixed in https://github.com/jupyter-widgets/ipywidgets/pull/3569, and upstream is now in the process of fixing/suppressing the newly-discovered warnings (see the [ChangeLog](https://github.com/jupyter-widgets/ipywidgets/commit/9fd4c3052ca90591d635ff802c2487196025a721#diff-48cd8b08129999cc6aaf4078c85eb99efd0cf0ed88331178f1a784781e9ee4cbR11) for some examples). Unfortunately I do not have time to investigate the specific problem in more detail right now.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211390
base-commit: c667f030692a7dfdf0aacef0e80c9803d772b76f
