From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mandoc: set HOMEBREWDIR on macOS
Date: Mon, 08 Feb 2021 22:02:38 +0000
Message-ID: <112441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112441
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makewhatis(8) from mandoc does some validation of man pages before
indexing them. Among other things it checks if the realpath of the
man page is below the directory that is to be indexed.

For software installed with homebrew man pages under /usr/local/share/man
will be symlinked to /usr/local/Cellar making makewhatis skipping them
while indexing. Setting HOMEBREWDIR creates an exception for this case.

Setting this in nixpkgs

* doesn't hurt in any conceivable way
* accounts for the rare use case that somebody uses homebrew and nix on
  macOS and wants to index their man pages using makewhatis from
  nixpkgs.

As a side note: Yes HOMEBREWDIR could also be (ab)used to allow for
makewhatis indexing man pages on NixOS (which symlink from
/run/current-system/sw/share/man to somewhere in /nix/store). This could
then be used to write an alternative module to documentation.man which
uses mandoc instead of man-db.

I'm very interested in this and currently trying to get a proper patch
for the /nix/store situation into mandoc (ideally for Guix' /gnu/store
as well). If that works out I'm planning to contribute a module for
mandoc based man pages in NixOS.

###### Motivation for this change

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112441
base-commit: 80de6d8d8cff72ae12a970b9e59c32f1f98c8c22
