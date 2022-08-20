From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Sat, 20 Aug 2022 23:35:37 +0000
Message-ID: <187588.c1221426505@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#issuecomment-1221426505
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gotcha, in that case, is there anything else to do here?

No, looks good to me. I just want to test it properly

> leaves me thinking there _might_ exist a reason why the `requiredKernelConfig` was not introduced here in the first place.

The kernel is not my area of expertice, but I think `kernel.features` is a mechanism to toggle some predefined sets of kernel build options (see `pkgs/os-specific/linux/kernel/common-config.nix`) and signal that said options are on/off (via a `passthru`) to NixOS modules. Kernels built with `manualConfig` lacks `features` and that's the reason why NixOS reported incorrectly that you lacked x86 emulation.

You can see some of these `features` in `pkgs/os-specific/linux/kernel/generic.nix`, however outside of `netfilterRPFilter` they are all unused. My guess is that this mechanism (the signalling part) is obsolete and should be removed since `requiredKernelConfig` can handle both common/manual config.

By the way this isn't the first time this happened: 714fdb425a90.
