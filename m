From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rt_6_1: init at 6.1.19-rt8
Date: Mon, 20 Mar 2023 13:41:25 +0000
Message-ID: <222174.rc1142139854@nixpkgs.nixlore.dev>
In-Reply-To: <222174.rc1142132961@nixpkgs.nixlore.dev>
References: <222174@nixpkgs.nixlore.dev> <222174.rc1142132961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222174#discussion_r1142139854
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -169,6 +169,14 @@ in {
>        ];
>      };
>  
> +    linux_rt_6_1 = callPackage ../os-specific/linux/kernel/linux-rt-6.1.nix {
> +      kernelPatches = [
> +        kernelPatches.bridge_stp_helper
> +        kernelPatches.request_key_helper
> +        kernelPatches.export-rt-sched-migrate

I thought that was intentional - none of the RT kernels have that patch.
I'll add it.
