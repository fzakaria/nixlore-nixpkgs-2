From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mindforger: remove use of deprecated QtWebKit
Date: Mon, 10 May 2021 18:18:13 +0000
Message-ID: <122476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122476
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed references to `QtWebKit` and migrated to `QtWebEngine`. See https://github.com/NixOS/nixpkgs/issues/53079 for context

Hit some minor snags where the compilation with `QtWebEngine` did not work out of the box, just a few missed references to `QtWebFrame` - fixed that with a patch. As a side note - I will talk to the developer to try to get the patches upstreamed.

###### Motivation for this change
I've noticed that `mindforger` no longer installs from master because of build failures coming from `QtWebKit`, took this opportunity to remove references to it as it's deprecated.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122476
base-commit: bbfe4e6a5ef92be765cd6dc4d6aabc54af935704
