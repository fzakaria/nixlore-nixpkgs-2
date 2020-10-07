From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium: 85.0.4183.121 -> 86.0.4240.75
Date: Wed, 07 Oct 2020 18:46:32 +0000
Message-ID: <99975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99975
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Testing status

| platform | attribute | status | tester |
| --- | --- | --- | --- |
| x86_64 | chromium | :heavy_check_mark: | @danielfullmer |
| x86_64 | nixosTests.chromium | :heavy_check_mark: | @danielfullmer  |
| x86_64 | google-chrome | | @primeos |
| aarch64 | chromium | | @thefloweringash |

@thefloweringash this one should be especially interesting to test on AArch64 due to the switch to LLVM 11 (no final release yet, currently at RC 6). Hope this won't cause any issues...

Note to self: I'll likely have to change the implementation of `enableVaapi` in the wrapper IIRC (Linux should now have a feature flag to enable it instead of disabling it - which is very nice). Not sure if I can take care of that before merging this PR due to the lack of build resources (help is welcome if someone is interested).

###### Things done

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99975
base-commit: 00e3a3a8552f844a82ddb56a9e96675bbea07739
