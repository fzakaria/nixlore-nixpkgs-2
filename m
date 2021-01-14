From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Thu, 14 Jan 2021 22:21:21 +0000
Message-ID: <109407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This draft is based on the idea of @FRidh in #48663 to add a new `meta.disabledBecause` attribute which can describe why a Python package can't be build. Instead of adding a new attribute with a similar purpose as an existing one (`meta.broken`), I tried to add the wanted feature to the existing attribute.

~~`meta.brokenBecause` allows to add a custom text to the current `Package ... is marked as broken ...` message. Setting a message also implies `broken = true` to reduce the chance of only setting a message, but not actually marking the package as broken.~~

Instead of only booleans, `meta.broken` can now also be set to a `string` containing a descriptive message which will be included in the `Package ... is marked as broken ...` message.

For example the message for disabled Python would look like this:
```
Package ‘python2.7-sqlparse-0.4.1’ in /.../pkgs/development/python-modules/sqlparse/default.nix:29 is marked as broken because interpreter python2.7 is not supported by this version, refusing to evaluate.

a) To temporarily allow broken packages, you can use an environment variable
...
```
I included the `buildPythonPackage` change in this PR to show the potential usage of the attribute. It can be split off when needed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109407
base-commit: e91b4362ec436eea23604287abeaa583e61aebf7
