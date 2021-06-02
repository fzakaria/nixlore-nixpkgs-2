From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Wed, 02 Jun 2021 12:31:02 +0000
Message-ID: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, there was no easy way to drop into a guest shell from the test driver. This PR adds the method `machine.shell_interact()`, which drops you into the "main" guest shell.
A few notes:
* This isn't super polished, you get a very bare-bones shell without anything pretty like tab completion.
* Killing the interactive session with `ctrl-d` or `ctrl-c` also ends the guest session.

A better implementation might be to set up a real ssh session, which would aleviate the above two issues. However, that would also be a lot more work than these 4 lines of code.

However, I think this is still worth adding since this is not very discoverable (even though it is pretty much built-in to python).

Open questions:

- [x] Should this be backported to 20.05?
- [ ] Is this important enough for a release note?

cc @domenkozar

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125372
base-commit: 7484c90d57525d1b4363604ce4f29cace1aa4488
