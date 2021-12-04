From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 00:32:52 +0000
Message-ID: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are quite a few changes here, happy to split this up if it helps, the commits are all split correctly

- Remove kernel dependency
This is something I had on my mind for a while. It had been discussed in another PR/issue around last year but I can't find the link back, iirc the feedback was rather positive, but memory tends to be embellished so please comment again.
EDIT: found https://github.com/NixOS/nixpkgs/pull/118121#issuecomment-812991529 I think that was it -- in particular kheaders is loaded automatically if needed now so that point is no longer a problem

As far as I can test it's all positive, the only thing I didn't test were stap probes (usdt) but I don't see how the stap build time dependency could have any impact on this given the source so I assume it'll still work if anyone uses it.
bpftrace should also have no impact as far as I can see, I've used it a bit without any trouble.

- reverting libbpf to 0.5.0
~~Now that's something worth discussing.
The upgrade to 0.6.0 made bcc go back to the vendored libbpf because libbpf was unusable ( #139867 ) and nobody blinked at that because libbpf is a real pain with compatibily; I'm frankly tempted to just remove the libbpf dependency and have all its users use their submodules instead (as pointed out, it's always compiled as static anyway so size won't change)
The alternative I'd see would be for the libbpf package to ship its own uapi/linux/btf.h and have its users rely on this one instead of the one we provide in glibc's linux headers; that would remove 99% of the conflict we've seen with libbpf (it's really always that), but I don't know how to make a header preferred over another one to do this. We could explicitly remove the header from linux-headers? That could break other things, but they'd always get the updated libbpf one...
(and I mean come on, it's a release tag and there are things in libbpf's btf.h that haven't been merged in linux master! What if the patch upstream gets refused?!)~~
EDIT: no longer reverting this, instead installing linux/btf.h from libbpf to avoid that compatibility problem; this appears to work.

Meanwhile we really shouldn't ship a libbpf nobody can use, so reverting is the most sensible choice to me.

- bpftrace and pahole upgrade: these are straightforward and work without the rest, so could be split out if this drags on

- EDIT:  bpftrace fails to build with libbpf 0.6.0 due to a typeof misusage in libbpf, workaround by not relying on that typeof

- EDIT: add a nixos test for bpf stuff (bcc and libbpf, using a vm to run tests as root)

cc @Mic92 @r-burns @saschagrunert @jonringer @vcunat 

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - I tried nixpkgs-review but it wanted to rebuild all kernels (which now depend on pahole) so stopped. I did rebuild bcc, bpftrace, pahole and libbpf with just about all variants of these patches, so I'm confident it works and that removing part of the PR is also OK.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148535
base-commit: f88b90f5c329a5a4d49e142315fbcb27986a13b1
