From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: provide a better error message when "imports" contains a list
Date: Wed, 03 Mar 2021 06:25:42 +0000
Message-ID: <114955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114955
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A user had a problem with their NixOS configuration because they had an `imports = [ [ ./path ] ]` with a nested list.

When the `imports` option of a module contains a nested list, a very cryptic error message is printed:

``` text
error: --- TypeError ---
at: (150:89) in file: /nix/store/bxl3kwj11yj2dxs35q58s7m1x87c0i7h-source/lib/modules.nix

   149|           unifyModuleSyntax fallbackFile fallbackKey (applyIfFunction fallbackKey m args)
   150|         else unifyModuleSyntax (toString m) (toString m) (applyIfFunction (toString m) (import m) args);
      |                                                                                         ^
   151| 

cannot coerce a list to a string
--- show-trace ---
```

This PR simply checks whether a to-be-loaded module is actually a list and throws an error with a more "helpful" error message:

![image](https://user-images.githubusercontent.com/20448408/109762498-ad835480-7bbe-11eb-9e59-9ec039ab80d4.png)

with the (very simplified) configuration:

``` nix
{ ... }:

{
  imports = [ [ "lol" "ok" ] ];
}
```

This new error message should be improved but it's fairly better now than it was before.
Ideally, it should show the faulty line with the a link to the line:column.

###### Things done

Sorry if this PR doesn't follow the guidelines for changes to the lib.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114955
base-commit: 2149ad5bdfa57b29135c1bf4ffa54d4eaa629730
