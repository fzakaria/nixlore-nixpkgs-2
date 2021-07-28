From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchmail: 6.4.16 -> 6.4.20
Date: Wed, 28 Jul 2021 22:02:39 +0000
Message-ID: <131898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131898
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
https://www.openwall.com/lists/oss-security/2021/07/28/5

Fixes: CVE-2021-36386

> Fetchmail has long had support to assemble log/error messages that are
> generated piecemeal, and takes care to reallocate the output buffer as needed.
> In the reallocation case, i. e. when long log messages are assembled that can
> stem from very long headers, and on systems that have a varargs.h/stdarg.h
> interface (all modern systems), fetchmail's code would fail to reinitialize
> the va_list argument to vsnprintf.
>
> The exact effects depend on the verbose mode (how many -v are given) of
> fetchmail, computer architecture, compiler, operating system and
> configuration.  On some systems, the code just works without ill effects, some
> systems log a garbage message (potentially disclosing sensitive information),
> some systems log literally "(null)", some systems trigger SIGSEGV (signal
> #11), which crashes fetchmail, causing a denial of service on fetchmail's end.

Qualifies for a direct backport

> Distributors are encouraged to review the NEWS file and move forward to
> 6.4.20, rather than backport individual security fixes, because doing so
> routinely misses other fixes crucial to fetchmail's proper operation,
> for which no security announcements are issued, or documentation,
> or translation updates.
>
> Fetchmail 6.4.X releases have been made with a focus on unchanged user and
> program interfaces so as to avoid disruptions when upgrading from 6.3.Z or
> 6.4.X to 6.4.Y with Y > X.  Care was taken to not change the interface
> incompatibly.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131898
base-commit: fb525f4486a80ba1aefa9c3a23f33ba366c244a7
