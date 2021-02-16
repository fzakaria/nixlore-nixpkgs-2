From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 00:38:26 +0000
Message-ID: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Provide a Sourcehut module.
Continuation of https://github.com/NixOS/nixpkgs/pull/65109

Example config with nginx, postfix, dovecot: https://git.srht.tomberek.info/~tomberek2/sourcehut-nix/tree

###### Things done
- updated Sourcehut version
- updated service definitions
- added default nginx setup for a single-machine deployment
- added docs

###### Current status and things tested
- meta: registration, email, signup, tokens, api, graphql
- git: create, push, trigger builds
- builds: logs, worker, 1 image working(nixos unstable)
- todo: create
- paste: create
- lists: create, receive, process, respond (see postfix configuration above)
- man: create
- hub: exists
- dispatch: exists, no test of functionality beyond gitsrht integration
- hg: NOT TESTED

###### To do
- [x] Bring in nginx configuration
- [x] Show postfix configuration
- [x] document manual steps needed
- [x] add more `builds` images 
- [x] test lists/git integration with PATCH
- [ ] test dispatch
- [ ] test hg


###### Steps
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113244
base-commit: 240b3cd5d38a116757e016936e5f8a1fb65b7e7c
