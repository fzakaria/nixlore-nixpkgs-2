From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exim: unconditionally build with dsearch lookups enabled
Date: Sat, 31 Oct 2020 10:17:10 +0000
Message-ID: <102217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102217
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

dsearch is required to do untainted lookups in directories. There's no reason not to build it in and it's a standard feature in other distributions. While it's been there forever the security changes around tainted inputs make its availability crucial.

Before:
```
$ nix-env -iA nixpkgs.exim
installing 'exim-4.94'
$ exim -C /dev/null -be '${lookup {passwd} dsearch {/etc}}' 
Failed: unknown lookup type "dsearch"
```
After:
```
/nix/store/wkyzw58lwlm7n72f93fph8fal39kiw6a-exim-4.94$ bin/exim -C /dev/null -be '${lookup {passwd} dsearch {/etc}}' 
passwd
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS

    *NOTE:* Tested using a local override instead of the real deal:

    ```
    exim = pkgs.exim.overrideDerivation (oldAttrs: {
      preBuild = ''
        ${oldAttrs.preBuild}
        echo "LOOKUP_DSEARCH=yes" >> Local/Makefile
      '';
    });
    ```
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102217
base-commit: 2da96f3f9c44cf87e07387321f4ca406c1a8bb7e
