From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] refactor: refactor jruby to allow multiple versions
Date: Fri, 07 Aug 2020 16:28:21 +0000
Message-ID: <94876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94876
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Many packages within Nix support multiple packages & a versionless
attribute that tracks "latest";

This refactors the JRuby derivation to be similar to that of Ruby
itself.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions (Debian)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

```bash
> nix-build $(pwd) -A jruby-group.v9_2_13_0
/nix/store/52nrl3czv5jxvpw9kvnvgaa7npwc4kkx-jruby-9.2.13.0

> nix-build $(pwd) -A jruby
/nix/store/52nrl3czv5jxvpw9kvnvgaa7npwc4kkx-jruby-9.2.13.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94876
base-commit: b9bf9c9236ae949d393746c2a915ee57d21815a5
