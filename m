From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/defaults: init
Date: Tue, 20 Oct 2020 08:07:37 +0000
Message-ID: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds a new NixOS module for configuring the default editor and
pager of a system. It also deprecates `users.defaultUserShell`, opting
to handle all three in one place for consistency. As with #16189, it
makes use of passthru attributes on applicable packages: editorCommand
for $EDITOR, and pagerCommand for $PAGER.

This gives every text editor in nixpkgs first-class support for being
configured as the default editor, without needing to create a new module
for each and every one of them. This avoids the need for changes such as
#100132, which are now handled totally generically. Configuration can be
done via packages themselves (or wrappers), further alleviating the need
for additional modules.

Like with #97171, this allows for removing more things from the system
path: nano is no longer a hardcoded dependency, sitting around unused
by those with different editing tastes. Since it now has a dedicated
option, it's easy to find where to configure the default text editor.

Additionally, the default editor and pager packages are now added to the
system path in the same location that their corresponding variables are
set, simplifying the surrounding logic and making it easier to follow.

As noted in [nixos/modules/programs/environment.nix](https://github.com/NixOS/nixpkgs/blob/97ba960aafb606b2b044cf29c7eca13ca9a7bb37/nixos/modules/programs/environment.nix#L3):

> Most of the stuff here should probably be moved elsewhere sometime.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101127
base-commit: a823dee9d9cdcbf9a3fd22a073e75a5bfb2b36eb
