From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 03 Aug 2020 14:28:30 +0000
Message-ID: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current configuration options are rather limited (without escaping from NixOS via `configDir` or `extraConfig`).

Second, the use of `slapd.conf`, which is what NixOS currently generates, is deprecated upstream. As a result, `extraConfig` is not a good long-term solution for complex configurations (and `configDir` completely removes the configuration from NixOS's control, so this is not a good solution either).

###### Things done

- Add a structured `services.openldap.settings`, that mirrors the structure of OpenLDAP's configuration. This is used to generate an LDIF file to load and test the configuration at run-time.
- Deprecate `extraConfig` and `extraDatabaseConfig`. This is deprecated upstream. Provide instructions to hopefully ease migration.
- Deprecate the old top-level options, with instructions on how to translate them to the new `settings`. They could still be supported, but the current API is poor in some respects (e.g. support for only one database), so for now I've deprecated them pending discussion.
- Use `Type = forking`, this way the service is not reported as up until it is ready to service requests.
- Add myself as a maintainer. It's only fair I look after the damage I've done here :stuck_out_tongue: 

This conflicts with #92544 (sorry!). I'm happy to add support for initial (as opposed to declarative) contents on top of this PR but haven't included that work here to keep the scope down a little.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94610
base-commit: 712c2405b1c4ddf461a1eafd640165583d1c0cca
