From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Thu, 27 Apr 2023 12:52:33 +0000
Message-ID: <228355.c1525643847@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1525643847
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you check that `/mnt-root/nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-integritysetup-generator` references (or is) a binary for the correct architecture? `file`, etc. (or even better: try to run the binaries yourself).
> 
> The file looks right.
> 
> ```
> /nix/store/vjn0b3lxayixaz41vwvn76dl5f83p1x5-systemd-253.3/lib/systemd/system-generators/systemd-cryptsetup-generator:
> ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/2fcdcxfnwz1h8hvbxmggzk0c7vm1j2bn-glibc-2.37-8/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
> ```
> 
> > Does that mean you want to run without the host nix store? In that case, it just makes sense to have a Nix store image or have it baked into your "whole system partition" (enabled by useBootLoader = true;)
> 
> Yes, I'd like to keep the store within the image (and have it survive reboots). Unfortunately, I can't build a `useBootLoader = true` image, that results in the following failure.
> 
> My configuration has the `darwin.builder` image running and configured as a substituter on the macOS /etc/nix/nix.conf so that it is able to build things requiring a linux builder. Unfortunately this appears to introduce the extra constraint of requiring KVM.
> 
> ```
> Failed to find a machine for remote build!
> derivation: 26p70ycm60ychxj98pa358yk39fw7z45-nixos-disk-image.drv
> required (system, features): (aarch64-linux, [kvm])
> 1 available machines:
> (systems, maxjobs, supportedFeatures, mandatoryFeatures)
> ([aarch64-linux], 8, [], [])
> error: a 'aarch64-linux' with features {kvm} is required to build '/nix/store/26p70ycm60ychxj98pa358yk39fw7z45-nixos-disk-image.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
> ```

Indeed, you need KVM to run a Linux VM for creating the disk image. That's an unfortunate limitation of `make-disk-image`, it can be reduced but require serious efforts to get rid of that.
