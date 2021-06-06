From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `runInLinuxVM` fails if `/dev/kvm` is not world-read-writable like it is in NixOS
Date: Sun, 06 Jun 2021 11:57:01 +0000
Message-ID: <124371.c855387251@nixpkgs.nixlore.dev>
In-Reply-To: <124371@nixpkgs.nixlore.dev>
References: <124371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124371#issuecomment-855387251
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VMs already proceed without hardware acceleration if KVM is not installed at all. I tested this with NixOS Tests on `x64_64` with NixOS.

At least for that case the relevant code I found is this:
https://github.com/NixOS/nixpkgs/blob/44a41a2e11d8e08045ad2ab09830c00865848496/pkgs/applications/virtualization/qemu/default.nix#L180-L185

I will submit a PR which fixes this check so that VMs also proceed without KVM in the scenario described above.

I am not 100 % sure if that is the best fix and if it should close this issue, because firstly I think it would be good to make users aware when KVM is not enabled, when the hardware/software support would allow it:
* because it's not installed or
* because the permissions are broken.

What would be a good way to emit such warnings?

Secondly I am also a bit confused about there being flags for hardware acceleration here as well:
https://github.com/NixOS/nixpkgs/blob/44a41a2e11d8e08045ad2ab09830c00865848496/nixos/lib/qemu-flags.nix#L24-L31

This makes it seem like`x86_64` is treated inconsistently with other architectures and I don't understand why.
