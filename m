From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Fri, 23 Apr 2021 13:29:16 +0000
Message-ID: <120341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changes:
Main files moved from . to MX.
JAR file has no .exe extension anymore
Icon format changed from icns to ico.
There is now a bundled JRE, should we use it? It may only be compatible with Linux, not macOS.

###### Motivation for this change

Update to a never version of CubeMX. All changes since 6.0.1 can be found [here (PDF)](https://www.st.com/content/ccc/resource/technical/document/release_note/b2/02/4b/e3/81/32/49/c4/DM00107607.pdf/files/DM00107607.pdf/jcr:content/translations/en.DM00107607.pdf).

Unfortunately, it seems like CubeMX doesn't work with the newer OpenJDK16, which contains the JRE on master. OpenJDK 15 works, though.
The two derivations I tested against:

- 9ryn07zmn2rp9nsiyvpq0jcw771lrgmi-openjdk-15.0.1-ga
- b8pk4qfj00rppf3nn0jzqi5va5d543mp-openjdk-16+36

**I'm not quite sure how to proceed with testing here.**

@wucke13

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120341
base-commit: ba6f0e8f03632e0c5ae74ae10d0f745d4413dfd5
