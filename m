From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Sat, 29 May 2021 18:51:35 +0000
Message-ID: <124888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Excited to get started with aarch64 but Emacs doesn't compile
as well does https://github.com/NixOS/nixpkgs/pull/124571 not fix the issue I have for me.

###### Things done

Felt lucky to have bumped into this commit https://github.com/emacs-mirror/emacs/commit/868f51324ac96bc3af49a826e1db443548c9d6cc so the work has been done for us.

As well I remove the osx upper limit, I think it's fair to say that we are ok making assumtions about recency of aarch64 apple m1 computers. But please correct me if I'm wrong.

Screen:
built with `nix-build -E 'with import <nixpkgs> { localSystem = "aarch64-darwin"; }; (import ./default.nix { localSystem = "aarch64-darwin"; }).emacs' -o result`
https://user-images.githubusercontent.com/6074754/120081794-a4235e80-c0bf-11eb-82aa-ff0bb11979e5.png

built with `nix-build -E 'with import <nixpkgs> { localSystem = "x86_64-darwin"; }; (import ./default.nix { localSystem = "x86_64-darwin"; }).emacs' -o result`
https://user-images.githubusercontent.com/6074754/120081895-2ad83b80-c0c0-11eb-9910-37d91fe8da30.png

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124888
base-commit: 16b157c3462f547e989faf7a74203bf0f44a9c94
