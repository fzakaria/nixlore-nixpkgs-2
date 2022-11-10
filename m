From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: init at 0.9.5
Date: Thu, 10 Nov 2022 05:09:11 +0000
Message-ID: <159830.rc1018658613@nixpkgs.nixlore.dev>
In-Reply-To: <159830.patch.4a7925fcc4bf@nixpkgs.nixlore.dev>
References: <159830@nixpkgs.nixlore.dev> <159830.patch.4a7925fcc4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159830#discussion_r1018658613
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "LKRG Linux Kernel module";
> +    longDescription = "LKRG performs runtime integrity checking of the Linux kernel and detection of security vulnerability exploits against the kernel.";
> +    homepage = "https://lkrg.org/";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ chivay ];
> +    platforms = platforms.linux;
> +    broken = kernel.kernelOlder "5.10" || kernel.kernelAtLeast "6.1";

```suggestion
    broken = kernel.kernelOlder "5.10"
      || kernel.kernelAtLeast "6.1"
      || ((kernel.structuredExtraConfig ? PREEMPT_RT) && kernel.structuredExtraConfig.PREEMPT_RT == lib.kernel.yes);  # LKRG does not support RT kernels
```
