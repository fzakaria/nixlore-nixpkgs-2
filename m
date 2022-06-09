From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: add kexec-tarball
Date: Thu, 09 Jun 2022 08:05:27 +0000
Message-ID: <176004.c1150804773@nixpkgs.nixlore.dev>
In-Reply-To: <176004@nixpkgs.nixlore.dev>
References: <176004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176004#issuecomment-1150804773
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kexec-boot.nix` from https://github.com/NixOS/nixpkgs/pull/161253 exposes a `config.system.build.kexecBoot` attribute, returning a directory with 3 files: the new kernel image, initrd and a shellscript invoking `kexec` with these files (assumed to be in the same directory).

These three files are meant to be copied to the other host. It explicitly doesn't bring bash, the kexec binary or anything else.

The kexec-tarball introduced here brings the `kexec` binary and all of its transitive dependencies in `nix/store` inside the tarball, which needs to be extracted to `/`. This assumes that location is something the user is able to write to.

Even if that was fine, or we'd have a static version of the binary that's more portable, we shouldn't try to "bringing kexec with us" - it requires support in the currently running kernel, and at least Debian has two ways to plumb it into the system. This should be the realm of the package manager of the distro (still) running on the machine.
