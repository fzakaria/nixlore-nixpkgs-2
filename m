From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/matrix-synapse: set public baseurl in example config
Date: Sat, 05 Aug 2023 20:05:43 +0000
Message-ID: <247386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247386
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In its current state, the example configuration for Synapse results in client applications
pointing to the value of `config.networking.domain` due to upstream defaults.
Instead, the example should set `services.matrix-synapse.settings.public_baseurl` to the value of `https://${fqdn}`.

Without this value, I found that email confirmation for new accounts would include a link pointing to a non-existent API endpoint on the root domain name (`example.com` i.e. where `/.well-known/` lives) instead of the real endpoint at the Synapse server's FQDN (`matrix.example.com`):

- **Expected**: <https://matrix.example.com/_matrix/client/unstable/registration/email/submit_token?token=...&client_secret=...&sid=...>
- **Actual**: <https://example.com/_matrix/client/unstable/registration/email/submit_token?token=...&client_secret=...&sid=...>

The Synapse documentation states:

From the [`public_baseurl` documentation](https://matrix-org.github.io/synapse/latest/usage/configuration/config_documentation.html#public_baseurl):

> The public-facing base URL that clients use to access this Homeserver (not including \_matrix/...). This is the same URL a user might enter into the 'Custom Homeserver URL' field on their client. If you use Synapse with a reverse proxy, this should be the URL to reach Synapse via the proxy. Otherwise, it should be the URL to reach Synapse's client HTTP listener (see ['listeners'](https://matrix-org.github.io/synapse/latest/usage/configuration/config_documentation.html#listeners) below).
>
> Defaults to `https://<server_name>/`.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247386
base-commit: cfff9bb026b066f55a4d1447635ba6e71fbbcc5e
