From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtapi: build the 'tapi' executable
Date: Tue, 08 Dec 2020 12:53:47 +0000
Message-ID: <106348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106348
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds the `tapi` executable to the libtapi package. The `tapi` executable can be used to create TBD files, i.e. text-based stubs for macOS dynamic libraries.

The main use I have in mind for this is osxfuse (now macFUSE). The osxfuse library in nixpkgs is currently built from source, but this sadly isn't ideal because the library is closely tied to the osxfuse kernel extension which isn't packaged in nixpkgs. Replacing the current osxfuse library with a TBD would make FUSE packages work more reliably by making it link to the osxfuse library that matches its kernel counterpart.

I also did a quick check to see if I could use this copy of the tapi executable to generate [darwin-stubs](https://github.com/NixOS/nixpkgs/blob/36b27ccf777476ff6ff19e8df99d75681f820c98/pkgs/os-specific/darwin/darwin-stubs/default.nix), but that unfortunately didn't seem to work out well. This version of tapi lacks support for "zippered" binaries (whatever that means), so it couldn't generate a TBD for `libSystem.B.dylib`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Package closure size
```
/nix/store/6k24c94hwqn6zfq018whzzq1k1rg0nca-libtapi-1000.10.8	  46.0M  # 21.03pre256644.b3193b24e44
/nix/store/p66pkx6syhjfd4gxqckv1n68lf8pzvgz-libtapi-1000.10.8	  71.2M  # this PR
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106348
base-commit: c76c05eb827293f99e666346456f5aa3d147805f
