From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Thu, 25 Feb 2021 22:37:02 +0000
Message-ID: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is an attempt to create a universal matrix appservice module. Currently, every time a new bridge is added to nixpkgs, an entire new module has to be created for that bridge. The issue is there are some major differences between how bridges/appservices are setup so creating a new module is the easiest method. But the modules end up with lots of similarities, because appservices do have some standard procedures.

In this module, the appservices can provide start scripts that will be provided necessary environment variables, so appservices can configure how their supposed to be run.
Registration files have tokens that are auto-generated, and important registration data can be supplied with the `registrationData` option. This is usually things like namespaces and aliases.

So if a user wants to setup a really unique bridge, they can setup the registration data, start script and configure everything properly. But if that bridge is based on a standard library(mautrix, mx-puppet, matrix-appservice), then that format can be set so you are not starting from scratch. And as new formats get introduced, it is relatively simple to add them to this module.

This makes it really easy to setup new bridges as long as the library is standard and the package exists, for example:
```
{ pkgs, ... }:
{
  services.matrix-appservices.services.whatsapp = {
    port = 29180;
    format = "mautrix";
    package = pkgs.mautrix-whatsapp;
  };
}
```
Since the format just sets defaults, anything can be overridden if you need something different(ex. use postgres or add service dependency).
###### Things done

I'm currently using this module on my server to run a mautrix and mx-puppet bridge.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114419
base-commit: 20222af9bbf11280f4da851179f0112d1818e9f2
