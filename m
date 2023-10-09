From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Mon, 09 Oct 2023 18:36:29 +0000
Message-ID: <258328.rc1350678342@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1350054941@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1350054941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1350678342
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -26,7 +26,7 @@ directory which is scanned by the ICL loader for ICD files. For example:
> 
>  ```ShellSession
>  $ export \
> -  OCL_ICD_VENDORS=`nix-build '<nixpkgs>' --no-out-link -A rocm-opencl-icd`/etc/OpenCL/vendors/
> +  OCL_ICD_VENDORS=`nix-build '<nixpkgs>' --no-out-link -A clr.icd`/etc/OpenCL/vendors/

Nope! ``clr.icd`` is it's own output as an analogue to ``rocm-opencl-icd``.
Making it just ``clr`` would break the script obviously.
In ``hardware.opengl.extraPackages``, unless nix is completely broken ``clr.icd`` should fetch ``clr`` as well for the proper link.
