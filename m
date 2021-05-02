From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] citrix_workspace: fix build / add mesa dependency
Date: Sun, 02 May 2021 12:25:13 +0000
Message-ID: <121501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121501
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A recent change in nixpkgs has made several binary packages break because they are now unable to find libraries from mesa.
```
       > autoPatchelfHook could not satisfy dependency libdrm.so.2 wanted by /nix/store/9zdaircmn2pin0918xr220rwvmvjzgnx-citrix-workspace-21.3.0.38/opt/citrix-icaclient/cef/libcef.so
       > autoPatchelfHook could not satisfy dependency libgbm.so.1 wanted by /nix/store/9zdaircmn2pin0918xr220rwvmvjzgnx-citrix-workspace-21.3.0.38/opt/citrix-icaclient/cef/libcef.so
       > Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
       For full logs, run 'nix log /nix/store/9asvd7b0acw7fksap12q6hkgpyahvlsj-citrix-workspace-21.3.0.38.drv'.
```
This PR just fixes the build.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121501
base-commit: f587042bb90c109e7b8bb7fc0def2576d87c8681
