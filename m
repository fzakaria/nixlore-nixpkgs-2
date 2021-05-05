From: "wlib" <wlib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _1password: 1.8.0 -> 1.9.1
Date: Wed, 05 May 2021 19:47:24 +0000
Message-ID: <121828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121828
X-GitHub-Login: wlib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Just to update the 1password cli. They added secrets automation to the 1.9.0 release and this is just the latest release anyways.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @joelburget @marsam

I just want to also include that we can probably use `passthru.updateScript`, but I'm not sure how to do so correctly. The 1password docs also mentions verifying the binaries with their provided signature https://support.1password.com/command-line-getting-started/#set-up-the-command-line-tool - but I had errors with gpg receiving keys (I manually verified instead). How can we automate this for the update script? I drafted this so far, but it errors:
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl pup gnused common-updater-scripts

set -eu -o pipefail

version="$(curl -Ls https://app-updates.agilebits.com/product_history/CLI | \
  pup '.cli-archs .linux a attr{href}' | head -n 1 | \
  sed -E 's/.+_v(.+)\.zip$/\1/')"
update-source-version _1password "$version"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121828
base-commit: c5173fe20851def75a5676a69a0d09b9d24ae428
