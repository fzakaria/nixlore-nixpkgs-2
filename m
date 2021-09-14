From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Tue, 14 Sep 2021 00:01:34 +0000
Message-ID: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The arrow-cpp package has since been upgraded to 5.0.0, but 4.0.1 is still necessary for some software. In particular, tensorflow-datasets -> apache-beam -> pyarrow<5.0.0 -> arrow-cpp. I'm working towards packaging tensorflow-datasets which will require this transitive dependency.

I've left the `arrow-cpp` attribute unchaged: it still points to `arrow-cpp_5` so this PR won't cause any breakages.

Random question: in all-packages.nix there is a hack to get it building on i686. Is anyone using arrow-cpp on i686 these days? Could we just drop support for that?

See https://github.com/NixOS/nixpkgs/commit/51b1d4b421740ceddf556b9e425b955d1ca3c53a for more information about the previous upgrade from 4.0.1 -> 5.0.0.

A brief overview of changes, since the git diff isn't especially helpful in this case:
* `default.nix` has been renamed to `generic.nix`
* `4.nix` contains version 4.0.1 and calls `generic.nix`
* `default.nix` contains version 5.0.0 and calls `generic.nix`

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137707
base-commit: 9b8d14c700f62d09f077cebf277b8db8e893031b
