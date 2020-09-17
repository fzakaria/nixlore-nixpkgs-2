From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Thu, 17 Sep 2020 08:18:07 +0000
Message-ID: <98151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to >= 0.7.20 fixes tests on macOS Catalina and newer:

            #   inet_pton has to be different on Mac OSX *sigh*
            assert IPAddress('010.000.000.001', flags=INET_PTON) == IPAddress('10.0.0.1')
    >       assert int_to_str(0xffff) == '::0.0.255.255'
    E       AssertionError: assert '::ffff' == '::0.0.255.255'
    E         - ::0.0.255.255
    E         + ::ffff

###### Motivation for this change

Package update and fixing tests on newer macOS versions.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98151
base-commit: 2a35f664394b379e0c0785cc769ff6ccc791be39
