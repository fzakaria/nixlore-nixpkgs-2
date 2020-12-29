From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tiramisu: init at 1.0
Date: Tue, 29 Dec 2020 22:19:44 +0000
Message-ID: <107917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107917
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This package is a notification daemon that prints notifications to stdout - allowing the user process notifications as they wish, for example by integrating it in their existing statusbar.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions (Arch)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note: I've added this:

    postPatch = ''
      sed -i 's/printf(element_delimiter)/printf("%s", element_delimiter)/' src/output.c
    '';

because `gcc` refuses to compile, erroring at line no. 88 in `src/output.c`:

                  printf(element_delimiter);

(Furthermore, this happens on `gcc 9.3.0` (NixOS), but not on `gcc 10.2.0` (Arch), when compiling the normal way.). I'm not sure if this strategy is the best way to make it compile, so if anyone knows a better or more idiomatic way, then please tell!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107917
base-commit: f6188ca545660da0aa722e7a50c1a3952da0a5ef
