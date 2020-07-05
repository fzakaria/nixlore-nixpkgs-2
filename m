From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/manual: Fix invalid link reference in release notes
Date: Sun, 05 Jul 2020 16:22:42 +0000
Message-ID: <92350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92350
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix NixOS manual build failure introduced by #83104.

  vp2rmnc0cagd9g8yz9hw30m78g3q35fb-nixos-manual-combined.drv
```log
manual-combined.xml:82287: element link: validity error : IDREF attribute linkend references an unknown ID "opt-nix.buildMachine"
 82283       </para>
 82284     </listitem>
 82285     <listitem>
 82286      <para>
 82287       The <link linkend="opt-nix.buildMachine">nix.buildMachine</link> option is now type-checked.
 82288       There are no functional changes, however this may require updating some configurations to use correct types for all attributes.
 82289      </para>

manual-combined.xml fails to validate
```###### Things done

- [x] Tested with nix build -f ./nixos --arg configuration '{ config = { fileSystems."/".fsType = "tmpfs"; boot.loader.systemd-boot.enable = true; };}' system`
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC @Valodim @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92350
base-commit: 7b2bdbea75a202c416941798aeb9544e2596fa3d
