From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnvim: icon support (GDK_PIXBUF_MODULE_FILE)
Date: Thu, 23 Jul 2020 15:46:03 +0000
Message-ID: <93706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93706
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be better ways of solving this I dont know about, but this seems to work on my pc, while the current package does not.

###### Motivation for this change
When running gnvim on nixos, i get the following error when autocomplete dropdown opens.
(The dropdown contains icons)
`Error { domain: gdk-pixbuf-error-quark, code: 3, message: "Unrecognized image file format" }'`
Full error here: https://github.com/vhakulinen/gnvim/issues/127#issuecomment-662434580

###### Things done
setting GDK_PIXBUF_MODULE_FILE in wrapper fixes the error, so I added:
`--set GDK_PIXBUF_MODULE_FILE "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \`
to makeWrapper, inspired by whats done here: https://github.com/NixOS/nixpkgs/pull/43421/files

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93706
base-commit: 2d6ab6e2f16b578e9b6f87fa5d8fc78b6151d189
