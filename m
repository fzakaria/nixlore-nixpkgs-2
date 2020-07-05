From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 14:41:41 +0000
Message-ID: <92339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add (g)feeds - an RSS/Atom feed reader for GNOME. Closes #91370.

###### Things done

I'm not familiar with Python / meson packaging so any feedback would be appreciated. The expression is largely based on the lollypop package.

Also one thing to note - I'm not sure what the package should be called gfeeds or just feeds. The executable is named gfeeds so is the upstream repo while the included desktop file names it as feeds and the package seems to be in a transition period.

I also picked a commit that was most recent version of master at the time I wrote the expression. The most recent tagged release had trouble parsing some of my feeds which was fixed on master so I used that instead try to hunt down the relevant patches to apply on top of a tagged release.

/cc @MetaDark who expressed interest in the package
/cc @jtojnar @worldofpeace as resident GNOME experts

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
GitHub: https://github.com/NixOS/nixpkgs/pull/92339
base-commit: 2fe2d0aeea8e7a14f4ef843755e2cb9e12d9085a
