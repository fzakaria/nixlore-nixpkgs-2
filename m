From: "tenaf0" <tenaf0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] GNOME 40: GDM now works and one can log in
Date: Tue, 06 Apr 2021 20:24:45 +0000
Message-ID: <118688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118688
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this commit, I managed to have gdm start up, and I could login into gnome-shell 40, where so far most things work, but I haven't tested every feature yet.

The problem was that PATH got deleted and the dbus daemon that would have started up gnome-shell couldn't find it. Unfortunately gnome-shell depends on gdm and gdm depends on gnome-shell (because I solved the issue by wrapping the dbus daemon with PATH set to gnome-shell's bin folder), so I had to create a bootstrap flag and unfortunately it builds gdm twice now. (gnome-shell builds without gdm, but then some "module" won't get built and nothing started up, but I didn't look into it more)

We could either create a minimal shell for gdm that gnome-shell could depend on to build the necessary parts, or fix the first problem some other way, but I wanted to first make sure that this is the only thing blocking it.

Also, I would be delighted if someone could look at my .nix code, I haven't written any in a long time, and was never too good at it to begin with. 


- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118688
base-commit: 5fab0dd2d08ad9de635f477d54584c8cf1e2b259
