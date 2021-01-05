From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] picom: misc fixes
Date: Tue, 05 Jan 2021 23:52:52 +0000
Message-ID: <108530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108530
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Build option `build_docs` was renamed to `with_docs` quite sometime ago: yshui/picom@3f2a671. This means that the manpage were not being build.
- Remove CFLAG `-fno-strict-aliasing` that seems to not be used anywhere in the upstream repository. This was probably added for `compton` a long time ago and never removed, since I can't find the commit that added this.
- Use release build. This is recommended upstream: https://github.com/yshui/picom#to-build.

Also, add myself as maintainer.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
~
❯ nix path-info -S /nix/store/zm67sy1dgccz8iz7gy9vw0s01cj5i2r7-picom-8.2/bin/picom # before
/nix/store/zm67sy1dgccz8iz7gy9vw0s01cj5i2r7-picom-8.2	 156816464

~
❯ nix path-info -S /nix/store/s1m8hars4bzjsidlkkphzycaaq24a46z-picom-8.2/bin/picom # after
/nix/store/s1m8hars4bzjsidlkkphzycaaq24a46z-picom-8.2	 156825808
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108530
base-commit: 544d4f3a91fc55ddb475bbc8adc31f9e783c2881
