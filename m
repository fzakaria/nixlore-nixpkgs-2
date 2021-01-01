From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sumneko-lua-language-server: init at 1.11.2
Date: Fri, 01 Jan 2021 03:23:19 +0000
Message-ID: <108093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108093
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
sumneko-lua-language-server: init at 1.11.2

Things I'm not happy with.

- [x] ~Currently sumneko requires that lua-language-server, bee.so, lpeglabel.so are all in the same directory, so with this derivation they are all in bin which pollutes path~
- [x] ~Currently sumneko does not expand "\~" to home directory, so logs write in "\~" (prior to some upstreamed patches, it was always writing to "root" which would default into nix store. I'm not sure if this can be addressed with wrap program or has to be fixed within sumneko~ I wrote a pretty large in-tree patch to work around this, so not happy about that either.

Both fixed, not sure if the former could have been done more cleanly/if extras is the appropriate directory to redirect to, and the latter required a fairly lengthy patch which is mostly copying functions from penlight.

It won't work on mac, since it requires MacOS 10.13 SDK to build.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108093
base-commit: 05b5b5491e822ec005d9cf4589e9eb75e2499d90
