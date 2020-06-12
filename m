From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraform-ls: init at 0.3.2
Date: Fri, 12 Jun 2020 10:47:41 +0000
Message-ID: <90181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90181
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This introduces the new official Terraform language server from HashiCorp. 

I am also not removing the existing community `terraform-lsp` in nixpkgs yet based on this comment from [HashiCorp](https://github.com/hashicorp/terraform-ls#terraform-ls-vs-terraform-lsp):
```
Both HashiCorp and the maintainer of terraform-lsp expressed interest in collaborating on a language server and are working towards a long-term goal of a single stable and feature-complete implementation.

For the time being both projects continue to exist, giving users the choice:
    terraform-ls providing
        overall stability (by relying only on public APIs)
        compatibility with any provider and any Terraform >=0.12.0
        currently less features
            due to project being younger and relying on public APIs which may not offer the same functionality yet
    terraform-lsp providing
        currently more features
        compatibility with a single particular Terraform (0.12.20 at time of writing)
            configs designed for other 0.12 versions may work, but interpretation may be inaccurate
        less stability (due to reliance on Terraform's own internal packages)
```

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90181
base-commit: 3437d3c64fd7578651d2695f9c43b4c972dfa9a5
