From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Thu, 28 Oct 2021 09:48:50 +0000
Message-ID: <143345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

upstream update.

I have one question. I was thinking of using the recently made `fetchYarnDeps` to not need the giant yarn.nix file. This would require a manual change to the upstream package.json. Basically package.json has two dependencies using the version format `file:path`, and those wouldn't work with fetchYarnDeps. At the moment the upstream package.json version for those 2 files needs to be amended anyways (to change the path). I am considering just fixing the version (which can be found in the mix.lock file). The drawback is that this is a manual change that would be hard to automate. The benefit is that it enables the use of fetchYarnDeps. Happy to have feedback on this.

@yu-re-ka btw tried using fetchYarnDeps with an empty hash, and it returned an error. It would be cool if like other fetchers, if you supply an empty hash, it assumes the `lib.fakeSha256`.

This PR only updates the package, there are also changes to the modules that I am currently testing.

(detail, but I opened a PR upstream to add the version to the package.json to not have problem with yarn https://github.com/plausible/analytics/pull/1416).
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143345
base-commit: 4c23c4076c9afa61d15562f418676e5b33a272ff
