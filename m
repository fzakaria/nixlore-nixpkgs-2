From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/hibernate: attempt to make slightly more robust
Date: Fri, 16 Apr 2021 01:06:47 +0000
Message-ID: <119587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119587
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This attempts to make this test a little bit more robust: it's
inherently janky, because the Nix store is only available over 9P
and the mount doesn't get resumed properly across reboots, but this
tries to make the best of it.

I _think_ what was happening before was that under some situations some
parts of the netcat binary were being paged out, and the attempt to
demand-page them back in was leading to... problems. Sometimes the test
would pass, sometimes it wouldn't.

Switching to using a static binary, which is then explicitly copied to
and run from /tmp seems to make this test pass much more robustly - at
least, I haven't been able to make it fail after running it 100 times in
this configuration.

Fixes #119567.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119587
base-commit: 294d1925af6462e55c76b49624b983036f0093b9
