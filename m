From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Tue, 22 Jun 2021 01:32:48 +0000
Message-ID: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Oil shell](https://www.oilshell.org) is a new shell that aims to retain compatibility with bash but brings in new feature that simplify shell scripting. Using it in nix would make shell scripting more accessible to many people (IMO). The drawback being that osh has not reached 1.0 yet and that there might still be some bugs.

This PR starts with a mix of shellcheck fixes, the ultimate goal being to be able to change the default shell shipped with stdenv.

Current state: Only shell fixes have been added to this PR at the moment, so stdenv should build fine. I am currently working on making the shell change work. The current error is related to a shell reference being included in the stdenv-stage3. At the moment stdenv-stage3 explicitely defines an `allowedRequisites` for bash.

@zimbatm I'm wondering who else might be interested by this. Specifically who we should make sure to expose early enough to know if this will be a no-go or not.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127736
base-commit: 3ddb8d5a7955eea6367d43b35e9f47e79361419f
