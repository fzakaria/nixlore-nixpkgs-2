From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:03:05 +0000
Message-ID: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #142191

What this PR does is rework how nixpkgs models a "plugin". (Note that there is a mismatch the language used by nixpkgs and Eclipse, specifically in what they refer to as a "plugin". But this already existed and can't really be fixed without creating confusing inconsistencies or just breaking backwards compat. And it's not really a big problem.)

Previously, the nixpkgs notion of a plugin was just a set of jars. These jars would be dumped into the dropins directory for an Eclipse instance.

The proposed nixpkgs notion of a plugin is a p2 update site, and an (optional) set of ids and versions which index into that update site. This gives Eclipse more information to help it resolve a working runtime.

This allows us to build a plugin derivation by mirroring a p2 update site locally. The problem with this is that a p2 update site is not a fixed resource, so the hash may change! An artifact in a p2 update site, for a given id and version, *is* specified to be a fixed resource, and so the hash shouldn't change, but artifacts can be added to an update site over time. The solution to this problem is to perform only a *partial* mirror, extracting a feature with a specific version and closing over its dependencies. I believe this should be reliable in practice, as the feature->plugin dependencies used are specified with exact versions.

###### Motivation for this change

Practical issues with the previous approach are outlined in #142191. More positively:

- This approach more closely aligns with the Eclipse model as its intended to be used, for what that's worth.
- I think it actually makes packaging eclipse plugins easier in most cases, as package maintainers can just use public-facing update sites as intended, rather than searching for zipped update sites (which aren't always available) or manually trawling for the transitive closure of jar dependencies which constitute a feature.
- The changes should be forwards compatible with 95% existing derivations out in the wild.

###### Problems with this change

There are probably some users out there with custom plugin derivations which will stop working, but hopefully it shouldn't be too much work to fix them. Specifically, derivations which directly call `buildEclipsePluginsBase` won't work, but I think that should be rare, as it's not a user-friendly mechanism to begin with.

There will be other edge-cases too. For instance jsonedit needed changing due to the dependency on the antlr runtime. Since there is no official packaging for the antlr runtime, the jsonedit project repackages it themselves and publishes it in the jsonedit p2 repo. This is fine, but they specify the dependency in such a way that you *have to* use their repackaged version to make the Eclipse resolver happy. This wasn't a problem with the old dropins model as the dropins mechanism is a bit looser with the rules for wiring everything up.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Since there will be a small number of breakages downstream, does this PR warrant release notes? I have tried to keep it compatible as far as possible; most users of Eclipse shouldn't notice.

I've manually tested the changes by configuring an Eclipse instance with the following plugins:
- `bndtools`: to make sure #142191 is actually fixed.
- `jsonedit`, `antlr-runtime_4_5`, `antlr-runtime_4_7`: as these were the only existing plugins which needed changing.
- `yedit`: to check that `buildEclipsePlugin` still works.
- `checkstyle`: to check that `buildEclipseUpdateSite` still works.

They all appeared to be correctly installed and working.

I'm not an expert in Nix packaging so I expect some questionable choices will surface in review! I'll put some of my own comments inline where I wasn't sure about things.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148006
base-commit: e114f0a58d767ee9c997de86c4a6973dfcf3c8cb
