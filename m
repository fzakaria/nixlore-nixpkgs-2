From: "jktr" <jktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/acme: extra lego flags
Date: Mon, 08 Jun 2020 01:22:05 +0000
Message-ID: <89779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89779
X-GitHub-Login: jktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When using the DNS resolvers of my VPS provider with the `cloudflare` DNS provider, the `DNS-01` challenge always fails because lego does not see the TXT record propagate in time. `--dns.disable-cp` (`security.acme.certs.<name>.dnsPropagationCheck`)  doesn't seem to help here. Explicitly adding the authorative DNS server via `--dns.resolvers "jade.ns.cloudflare.com"` to the lego command line would fix this problem, but the acme module does not provide an option to add global options.

#80900 already added `extraLegoRenewFlags` to allow specifying extra options for the `renew` subcommand. This PR extends this with a `extraLegoRunFlags` option for the `run` subcommand and an `extraLegoFlags` option for global lego options. These serve to both solve the above problem and expose several lego cli options that are currently inaccessible but may be of interest to advanced users.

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89779
base-commit: 92c3267ad4adcf5db15baf2cbb25c15f65b6b86f
