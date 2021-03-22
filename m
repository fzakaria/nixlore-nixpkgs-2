From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wrappers: ensure wrapped binaries exist
Date: Mon, 22 Mar 2021 08:43:37 +0000
Message-ID: <117188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117188
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Today it's possible to define `security.wrappers` that do not exist causing
failure at execution time. See #47838.

We can do better than that.

The wrappers are done at activation, so instead of failing there (that would be
better than the current situation but not ideal), use runCommand to create a
dummy package that checks for the existence of the wrapped binary.

We pull that package into the activationScript as a comment (we're not doing
anything with it) to ensure it's referenced. This is really not pretty, but I'm
very open to better ideas.

There's quite a bit of noise from `nixpkgs-fmt` so I will suggest looking at this PR using with [whitespace ignored](https://github.com/NixOS/nixpkgs/pull/117188/files?w=1).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117188
base-commit: a726c366e7b130e08eb25c1e90dc0ab3ae8b64a6
