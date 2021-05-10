From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tor: harden ProcSubset and ProtectProc
Date: Mon, 10 May 2021 13:41:35 +0000
Message-ID: <122452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122452
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`ProcSubset` and `ProtectProc` are new [systemd options](https://www.freedesktop.org/software/systemd/man/systemd.exec.html) available. AFAICS such hardening is not causing trouble.

`systemd-analyze security tor` before:
```
✗ ProcSubset=                                                 Service has full access to non-process /proc files (/proc subset=)                                    0.1                                                                                                                                                                                                                                                           
→ Overall exposure level for tor.service: 1.3 OK 🙂
```
`systemd-analyze security tor` after:
```
✓ ProcSubset=                                                 Service has no access to non-process /proc files (/proc subset=)                                         
→ Overall exposure level for tor.service: 1.1 OK 🙂
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122452
base-commit: 0cfa5cc54f43ccec1a6e62865c7f429b9a0f6374
