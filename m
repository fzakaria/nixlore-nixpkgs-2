From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mautrix-telegram: add documentation for setting arbitrary secrets
Date: Tue, 10 Nov 2020 21:35:34 +0000
Message-ID: <103347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103347
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

`services.mautrix-telegram.environmentFile` can be used to set arbitrary options and is not limited
to the five tokens listed in the original documentation.
In my case, I used it to set `bridge.login_shared_secret` (as a secret, it should not be added to the store), which maps to the environment value `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET`.

This PR adds documentation on how to override arbitrary other settings.
This is possible because of the changes here: tulir/mautrix-telegram#332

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
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@pacien might want to have a look at this, too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103347
base-commit: cdbc633771ff46d4d985272aaeb5334342becaf2
