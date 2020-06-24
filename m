From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] aws-okta: 0.26.3 -> 1.0.2
Date: Wed, 24 Jun 2020 10:41:18 +0000
Message-ID: <91400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91400
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Update package 0.26.3 -> 1.0.2 (diff https://github.com/segmentio/aws-okta/compare/v0.26.3...v1.0.2)
- Embed package version in build
- Remove obsolete dependencies

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
     - Tested `aws-okta -d add` :heavy_check_mark:
     - Tested `aws-okta version` :heavy_check_mark:
     - Tested `aws-okta exec` :heavy_check_mark:
   - [x] macOS
     - Tested `aws-okta -d add` :heavy_check_mark:
     - Tested `aws-okta version` :heavy_check_mark:
     - Tested `aws-okta exec` :heavy_check_mark:
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - Before
    ```
    nix path-info -h -S ./result
    /nix/store/2fpl97qijbqyp9z25ag03mv9y0d40w9f-aws-okta-0.26.3       50.2M
    ```
  - After
    ```
    nix path-info -h -S ./result
    /nix/store/ga0rdb9347rg22ia51cmyvngskcxwvy1-aws-okta-1.0.2        47.3M
    ```
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91400
base-commit: c56e688d4bdb8ab419bd67dda4eac4b6c1e5ad04
