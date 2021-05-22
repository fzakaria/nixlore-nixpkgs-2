From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Sat, 22 May 2021 09:43:38 +0000
Message-ID: <124000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging the v2 fork of Open Watcom, a C/C++/F77 compiler & assembler for targeting anything from DOS & OS/2 to Windows & Linux, from x86 & IA-32 to MIPS & Alpha AXP.

This is a source build of the v2 fork. We already have the last official OW 1.9 binary release packaged as `open-watcom-bin`. I renamed the `open-watcom-bin` directory to just `open-watcom`, moved the binary package from `default.nix` to `bin.nix` and made this source package the new `default.nix` for `open-watcom`. Maybe we could also add a source build of 1.9 à la `open-watcom-1_9`?

Tasks:

- [x] ~~Some x86_64(-linux?) binaries crash with SIGSEGV~~
      ~~I don't know if that's expected (I could fix all other crashes so far), I'll talk with upstream about it.~~
      Confirmed upstream bug. Fixed with bump.
- [x] Docs building is disabled because it takes *hours*, check if that's fixable
      The docs rely on an old DOS-only tool that gets run via DOSBox. I don't know if tweaking any settings would help, but building the docs adds anywhere from 1 to 2½ hours to the build time for me (with the toolchain itself needing only ½h). The wiki mentions something to fix DOSBox never returning (which may be referring to this?)
      https://github.com/open-watcom/open-watcom-v2/wiki/Build#troubleshooting
- [x] There seems to be ARM support on Linux & macOS (meta.platforms in general could need another look-over)
      The build process errors on "Unknown CPU architecture" if I try to build it on my RPi though. I'm not sure if the `__arm__` etc defines it's checking for exist on AArch64 and if this is an error on their part or if there genuinely is no support for 64-bit ARM (yet).
      [Relevant code here](https://github.com/open-watcom/open-watcom-v2/blob/047386398d3b538c8ba9792714e6143b1f44f0ca/bld/wmake/c/mglob.c#L118-L133).
- [x] Somewhere, the current date is being inserted into the build. Still need to figure out where & patch it out.
- [x] Maybe some tests to check if the whole toolchain & its targets work?

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (x86_64-linux)
   - [ ] macOS (x86_64-darwin)
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124000
base-commit: 461a7d223c7f32b4eb9727e07a93f873568ff0ad
