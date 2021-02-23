From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Tue, 23 Feb 2021 03:29:39 +0000
Message-ID: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://metacpan.org/release/SRI/Mojolicious-9.10

As this is a major release, this also includes some updates of other modules that depend on this, as well as introduces the new `perlPackages.MojoIOLoopDelay` dist that spins off the deprecated `Mojo::IOLoop::Delay` module from the main Mojolicious release.

Another change is ~~marking `perlPackages.OpenAPIClient` as broken due to it needing a removed module from `JSON::Validator`~~ updating `perlPackages.OpenAPIClient` and `perlPackages.JSONValidator` to account for their new Mojolicious feature dependency.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114065
base-commit: a6155fc19e31fe0a49b75409d02a2d8b6bb97aa0
