From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sat, 21 Nov 2020 21:51:07 +0000
Message-ID: <104530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/m13253/dns-over-https

This is a Go implementation of a DoH client and server.

Includes a nixos module with rudimentary customisation and tests.

###### Motivation for this change

I couldn't find another server in nixpkgs that allows proxying dns-over-https requests, nor a package for this one.

I wanted the ability to host my own DoH server that applications supporting it directly (e.g. Chrome/Firefox) can be configured to talk to. In my case I have nginx in front of it, and point it at a local unbound.

The package also supports a DoH client, which I haven't tested as thoroughly. unbound natively supports DoT upstreams, and there are other packages like stubby, https-dns-proxy and dnscrypt-proxy2 competing in this space.

Actually, it looks like dnsproxy may do this and more, but I haven't tried it, and it doesn't look to have a service? (https://github.com/AdguardTeam/dnsproxy https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/dnsproxy/default.nix)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104530
base-commit: 904f124247b94744a1f780f5ecef22a53f41c9a9
