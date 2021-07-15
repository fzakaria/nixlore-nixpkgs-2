From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] asciidoc: support cross-compilation
Date: Thu, 15 Jul 2021 20:38:04 +0000
Message-ID: <130305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130305
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After working on this for way too long, I figured out how to get asciidoc cross-compiling.

We need to build asciidoc for the build platform first, unfortunately. But this seems like the easiest / best way to get this working, unless someone else has a better idea. I'm always open for ideas to make this nicer.

I checked the output and there are no build system paths left, so that's good.

I just thought about the fact that it's probably defined as buildInput where it shouldn't be, causing the cross-compilation. Anyhow, anyone willing to 'cross-compile' it can do it with this patch :).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130305
base-commit: f5074933b7280ce32e1a756e6468a5321cb885de
