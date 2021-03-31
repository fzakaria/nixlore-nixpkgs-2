From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bcc: devendor libbpf
Date: Wed, 31 Mar 2021 04:08:27 +0000
Message-ID: <118121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118121
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Follow-up cleanup after discussion in #116588

###### /!\ Warning /!\

While this does build on linuxPackage_latest, this will be much pickier about building "against" older linux kernels than it used to be.
The rationale is that libbpf when vendored also in turn vendored linux headers appropriate for the libbpf version considered, but these are no longer available so we depend on every latest libbpf feature being present in the associated linux headers.

Linux is careful about ABI breakage so in practice using vendored libbpf headers was a good idea: it doesn't harm to have newer includes that define strictly more enum values and the code has runtime detection (well, trying to use newer features will just fail with ENOTSUP) -- it might actually make sense to have libbpf install its vendored linux uapi headers as well as its regular headers and have bcc/other bpf tools use these to avoid dependency hell...


TL;DR: with this patch, bcc will now only compile on linux kernels newer than bcc release date unless bcc is patched conditionally (e.g. to build with a 5.10 kernel removing a single line is enough: https://gitlab.alpinelinux.org/alpine/aports/-/raw/a55371125e8fd13800e8a394c80a4a4f930af64f/community/bcc/fix-newer-kernel-header-missing-enum.patch )

With that said it might be better to keep the current vendoring...

Cc @mic92 @ragnard @thoughtpolice (maintainers)


###### Things done


- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118121
base-commit: 2b5aed09eefd70880a7586b266dd498420f437d5
