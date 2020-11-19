From: "colatkinson" <colatkinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cgit: strip debug symbols from cgit.cgi
Date: Thu, 19 Nov 2020 07:03:30 +0000
Message-ID: <104246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104246
X-GitHub-Login: colatkinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The debug symbols result in an unneeded runtime dependency on GCC, and properly stripping them shrinks the size of the closure significantly.

Before: `/nix/store/8w3jvkmbkxd2jh3bg0w9pfhas81x8kd3-cgit-1.2.3    343805152`
After: `/nix/store/gn64n0w8f7yqrzwwzcg8gi6v638hxfyk-cgit-1.2.3    147108936`

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

My primary use case for this is generating Docker images, so that's what I've been testing with.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104246
base-commit: c999bcbf8971470f6dda8f430237af4f4ea1d6c1
