From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-vm-tools: 11.2.5 -> 11.3.0
Date: Mon, 12 Jul 2021 00:31:12 +0000
Message-ID: <129978.c877889428@nixpkgs.nixlore.dev>
In-Reply-To: <129978@nixpkgs.nixlore.dev>
References: <129978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129978#issuecomment-877889428
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129978` at 42ea61bc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- open-vm-tools
- open-vm-tools-headless

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/open-vm-tools/default.nix:1:62:
```
  |
1 | { stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook, fetchpatch,
  |                                                              ^
```
- warning: unused-argument

Unused argument: `linux-pam`.
Near pkgs/applications/virtualization/open-vm-tools/default.nix:5:3:
```
  |
5 |   linux-pam, libdrm, udev,
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/open-vm-tools/default.nix:69:5:
```
   |
69 |     license = licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rpcsvc-proto is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/virtualization/open-vm-tools/default.nix:24:3:
```
   |
24 |   buildInputs = [ fuse glib icu libdnet libdrm libmspack libtirpc openssl pam procps rpcsvc-proto udev xercesc ]
   |   ^
```
