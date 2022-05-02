From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic: fix evaluation on some platforms
Date: Mon, 02 May 2022 17:37:21 +0000
Message-ID: <171268.c1115160700@nixpkgs.nixlore.dev>
In-Reply-To: <171268@nixpkgs.nixlore.dev>
References: <171268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171268#issuecomment-1115160700
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These logs aren't exposed.  For reference, from https://matrix.to/#/#infra:nixos.org
```
May 02 13:42:54 bastion update-nixos-unstable-start[3724564]:  $ tar xfJ /scratch/hydra-mirror/release-nixos-unstable/nixos-22.05pre373923.e1aa7957056/nixexprs.tar.xz -C /scratch/hydra-mirror/release-nixos-unstable/nixos-22.05pre373923.e1aa7957056/unpa>
May 02 13:43:00 bastion update-nixos-unstable-start[3724564]:  $ generate-programs-index /scratch/hydra-mirror/nixos-files.sqlite /scratch/hydra-mirror/release-nixos-unstable/nixos-22.05pre373923.e1aa7957056/unpack/nixos-22.05pre373923.e1aa7957056/prog>
May 02 13:43:00 bastion update-nixos-unstable-start[3724698]: warning: unknown experimental feature 'ca-references'
May 02 13:43:04 bastion update-nixos-unstable-start[3724698]: 55406 top-level paths, 68567 paths in closure
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]: error: attribute 'i686' missing
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:        at /scratch/hydra-mirror/release-nixos-unstable/nixos-22.05pre373923.e1aa7957056/unpack/nixos-22.05pre373923.e1aa7957056/pkgs/os-specific/linux/bionic-prebuilt/default.nix:7:18:
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:             6|
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:             7|   prebuilt_crt = {
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:              |                  ^
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:             8|     aarch64 = fetchzip {
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:        … while evaluating the attribute 'installPhase' of the derivation 'i686-bionic-prebuilt-ndk-release-r23'
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:        at /scratch/hydra-mirror/release-nixos-unstable/nixos-22.05pre373923.e1aa7957056/unpack/nixos-22.05pre373923.e1aa7957056/pkgs/stdenv/generic/make-derivation.nix:205:7:
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:           204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:           205|       name =
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:              |       ^
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:           206|         let
May 02 13:45:25 bastion update-nixos-unstable-start[3724698]:        … in package 'bionic':
May 02 13:45:26 bastion update-nixos-unstable-start[3724564]: Command failed with code (1) errno (0).
```
