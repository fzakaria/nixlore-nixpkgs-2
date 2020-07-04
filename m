From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libwebsockets: Change default CMake flags for package
Date: Sat, 04 Jul 2020 19:48:04 +0000
Message-ID: <92291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92291
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds some configuration options to the libwebsockets package.

* `withPlugins` :: Plugin support, this was already present but used to be non-configurable
* `withIPv6` :: IPv6 support
* `withSocks5` :: Socks5 support

Libwebsockets has numerous other configuration options which can be found [here](https://github.com/warmcat/libwebsockets/blob/master/CMakeLists.txt#L83).
I'm not quite sure if it makes sense to support all of them in nixpkgs, but I would of course be willing to add them.

###### Motivation for this change

This is a prerequisite to #91549, as cloud support for netdata requires a libwebsockets build with non-default options.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92291
base-commit: e8c1ff9ef8a18ec0bd59aab7b02b2be7019b8235
