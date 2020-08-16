From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] eolie: 0.9.63 -> 0.9.99, fix build
Date: Sun, 16 Aug 2020 06:27:56 +0000
Message-ID: <95559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95559
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken reviewing another package

one issue is that it needs to be ran like `WEBKIT_DISABLE_COMPOSITING_MODE=1 ./result/bin/eolie` currently because webkitgtk is built with `-DENABLE_GLES2=ON`. Further information can be found https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=229491

example GLES error:
```
Cannot create EGL window surface: EGL_BAD_MATCH
```
The program would launch, but fail to render a web page

I added some additional switches to webkitgtk to disable this option.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/95559
base-commit: a379617057e41d6f07de81aa1d944c5ee17e644d
