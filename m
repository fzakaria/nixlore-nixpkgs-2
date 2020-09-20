From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.mohawk: init at 1.1.0
Date: Sun, 20 Sep 2020 17:57:01 +0000
Message-ID: <98336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98336
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is actually part of getting the `alerta` Python package fixed. My understanding from the [20.09 Hydra failure](https://hydra.nixos.org/build/126663768/nixlog/1) is that Alerta is failing because `requests-hawk` is not packaged. And `requests-hawk` needs `mohawk`. So if this is correct my plan was to follow this PR up with `requests-hawk`, then seeing if that fixes Alerta.

This seems to pass all tests with all Python versions, however I am not sure how to actually try importing a Python package from `result`, so I haven't tested this even imports. I guess I could temporarily put a command into the check phase that just tries to import it, but I was hoping someone had some guidance on the best practice for this.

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98336
base-commit: 7c7ee5877586641a19d5e504fc80b192fa008e8f
