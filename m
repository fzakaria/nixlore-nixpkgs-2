From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 20:01:05 +0000
Message-ID: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I have been ~~brainwashed~~ convinced by @grahamc that the `ensure*` options aren't a good fit for NixOS. I'm seeking to remove these options from both the `mysql` and `postgresql` modules, but still leave other module authors who wish to provision databases with a reasonable way to do so. My plan for `postgresql` and `mysql` was as follows:
- remove the `initialDatabases`, `ensureDatabases` and `ensureUsers` options
- add an `activationScripts` option which module authors (and NixOS users) can use to write idempotent sql statements, via shell code, which will be executed as the `mysql`/`postgresql` super admin user to do things like provision local accounts, databases, etc... (ie. replace the `ensureDatabases` and `ensureUsers` options with a new option that provides the same functionality, but with even more flexibility)
- replace all usage of `initialDatabases`, `ensureDatabases` and `ensureUsers` in NixOS with the new `activationScripts` option
- **strongly** caution NixOS users against carelessly using the `activationScripts` option, very explicitly explaining how it leads to systems which aren't reproducible and why that is bad
- separate the execution of the sql in the `activationScripts` option from the `postgresql`/`mysql` `systemd` service so a full restart of `postgresql`/`mysql` is not required every time someone alters `activationScripts` - which is a **significant** advantage over simply tacking more snippets onto the `.postStart` of the database `systemd` units

You might ask **why should we get rid of the `ensure*` options?**
Aside from promoting systems which aren't reproducible, the `ensure*` options have a few other major problems with `postgresql`, mainly dealing with encoding and extensions. Currently all attempts to extend the `ensureDatabase` options have led to scenarios where a users `configuration.nix` could very easily not match the reality of what the database actually looks like. After investigating what it would take to make the `ensure*` options truly reproducible and actually enforce what they describe I came to the conclusion this is simply a bad idea because any database changes we might make can lead to data corruption and require a backup before making them - something we don't want to do every time the user does a rebuild.

While some will argue that users can simply add sql statements to the `.postStart` of the `mysql`/`postgresql` `systemd` units I do see this as somewhat hacky, providing no documentation, and causes `mysql`/`postgresql` restarts with no easy and user-facing-api friendly way correct that.

NOTE: this is to replace https://github.com/NixOS/nixpkgs/pull/84146 and https://github.com/NixOS/nixpkgs/pull/94048. The `postgresql` variant of this PR will follow shortly after, if this is merged.

NOTE: @aszlig - I didn't provision a separate `systemd` unit for each snippet because I wanted to mimic `system.activationScripts` - I found that to be a reasonable interface with a good set of trade-offs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107342
base-commit: a5a819e059ae7db805e0a5cc038bb6510be099ad
