From: "htower" <htower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] X2goserver: fix shared folders mounting
Date: Sat, 12 Jun 2021 10:16:47 +0000
Message-ID: <126655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126655
X-GitHub-Login: htower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current version does not mount shared directories, and the client displays a message that the perl module `File::Which` was not found (I added hyphenation for ease of reading):

```
Can't locate File/Which.pm in @INC (you may need to install the File::Which module) (@INC contains: 
/nix/store/vvdq0csc47bh6i2hnmsas9ccjk1ap3gn-perl-5.32.1-env/lib/perl5/site_perl/5.32.1/x86_64-linux-thread-multi
/nix/store/vvdq0csc47bh6i2hnmsas9ccjk1ap3gn-perl-5.32.1-env/lib/perl5/site_perl/5.32.1 /nix/store/vvdq0csc47bh6i2hnmsas9ccjk1ap3gn-perl-5.32.1-env/lib/perl5/site_perl
/nix/store/07j6d0lr6p1gjxi2qhf6wn88nl81x5jj-perl-5.32.1/lib/perl5/site_perl/5.32.1/x86_64-linux-thread-multi
/nix/store/07j6d0lr6p1gjxi2qhf6wn88nl81x5jj-perl-5.32.1/lib/perl5/site_perl/5.32.1
/nix/store/07j6d0lr6p1gjxi2qhf6wn88nl81x5jj-perl-5.32.1/lib/perl5/5.32.1/x86_64-linux-thread-multi
/nix/store/07j6d0lr6p1gjxi2qhf6wn88nl81x5jj-perl-5.32.1/lib/perl5/5.32.1) 
at /nix/store/fpdbjgbp4c85p38rbsidphsy9dhng8v5-x2goserver-4.1.0.3/bin/.x2gomountdirs-wrapped line 25.
BEGIN failed--compilation aborted at /nix/store/fpdbjgbp4c85p38rbsidphsy9dhng8v5-x2goserver-4.1.0.3/bin/.x2gomountdirs-wrapped line 25.
```

This message corresponds to what `x2gomountdirs` (`/usr/local/bin/x2gomountdirs`) outputs on a nixos system with `x2goserver` installed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126655
base-commit: 2d641a29abeee4ab098e404b25b359b6f00aada6
