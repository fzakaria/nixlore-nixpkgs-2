From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/modules/jenkins: add `withCli` option
Date: Wed, 05 May 2021 00:56:47 +0000
Message-ID: <121756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121756
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Jenkins has a CLI!
https://www.jenkins.io/doc/book/managing/cli/

This might allow more options to be added to the module later on...
(for example, the credentials has an API usable via the CLI - https://github.com/jenkinsci/credentials-plugin/blob/master/docs/user.adoc)

I am not yet too familiar with modules development. Here are two points that might be problematic with this PR.

  1. The tests for `jenkins` aren't very elaborate, so I did not try at all to test the introduced option... Should I?
  2. Probably this is pretty inefficient (downloading the CLI as part of the post start script of the related `systemd` unit). I searched into the `jenkins` war file (that is used to build `pkgs.jenkins`), but could not find the `.jar` for the cli... And the documentation clearly indicates to install the CLI by downloading the `.jar` from a running instance :confused:

Thanks!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Signed-off-by: Pamplemousse <xav.maso@gmail.com>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121756
base-commit: 2149ad5bdfa57b29135c1bf4ffa54d4eaa629730
