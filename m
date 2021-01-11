From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remove ufraw and the gimp plugin
Date: Mon, 11 Jan 2021 01:07:34 +0000
Message-ID: <108993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108993
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nixpkgs/issues/97946
```
commit 4e4c61d46e25c44cd6fc6ba2fbf5676dd2e03705
Author: Florian Klink <flokli@flokli.de>
Date:   Mon Jan 11 02:04:20 2021 +0100

    ufraw: remove
    
    This is broken and unmaintained. nufraw seems to be a drop-in
    alternative.
    
    Closes https://github.com/NixOS/nixpkgs/issues/97946.

commit 07e6b3bdb3ae32ec9a82c728cb25dffd75cf1736
Author: Florian Klink <flokli@flokli.de>
Date:   Mon Jan 11 02:03:35 2021 +0100

    gimpPlugins.nufraw: expose, remove broken gimpPlugins.ufraw

commit f09dc88cc727a83016c81f243179ff06e7878785
Author: Florian Klink <flokli@flokli.de>
Date:   Mon Jan 11 02:02:55 2021 +0100

    nufraw: provide gimp plugin
    
    This introduces a new "gimpPlugin" output, similar to how it was done in
    ufraw.

```
I didn't run the nufraw plugin, but it builds fine.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/108993
base-commit: e35938ab71ad19a82da135928f1e1d08ace79f65
