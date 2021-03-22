From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steam: Add Loop Hero dependencies
Date: Mon, 22 Mar 2021 21:45:31 +0000
Message-ID: <117287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117287
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds dependencies necessary for Loop Hero game on Steam to run.

`libidn2`, `libpsl`, `nghttp2.lib` and `openssl_1_1` are dependencies of curl. Loop Hero happens to vendor libcurl, but none of packages libcurl depends on. `openssl_1_1` won't conflict with OpenSSL provides by Steam runtime as those have different versions (1.0 vs 1.1). I'm not expecting issues with inclusion of OpenSSL 1.1 considering this library co-exists on Ubuntu with Steam provided OpenSSL 1.0, and nothing breaks due to that.

`rtmpdump` is necessary for game to run. Curiously, the game does vendor `librtmp.so.1`, however for whatever reason it calls it  `librtmp.so.0` which means that an attempt to vendor a dependency doesn't actually work. Oh well.

I would like to point out that `libidn2` depends on `bootstrap-tools` which bloats the closure. This is something that may be worth looking into. This change makes Steam 100MB larger, mostly because of `bootstrap-tools` being included for no real reason. That said, I don't see it as a blocker for this pull request necessarily because as it turns out, this issue affects all installations of NixOS unstable as `systemd` requires `libidn2`, it probably should be fixed, but I think it's out of scope for this pull request.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117287
base-commit: fdb83b81b2e6c0a413619431863e7163977e835d
