From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acme-client: build with gcc
Date: Fri, 11 Sep 2020 05:09:24 +0000
Message-ID: <97734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97734
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

acme-client fails to build with clang, which breaks the build on darwin.

###### Motivation for this change

Trying to fix broken builds on Darwin for ZHF.

ZHF: #97479

acme-client has a compilation error:
```
./compat.h:55:8: error: expected parameter declarator
size_t strlcat(char *, const char *, size_t);
```
This error goes away when compiling with gcc, so I set the package to use gccStdenv, after looking to see what similar packages did for this sort of issue.

If there's a better way to handle this, I'm open to feedback.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97734
base-commit: 9e7d5d9af47a1f939543483cb9fc58b2c933c9c0
