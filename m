From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for Intel GPUs
Date: Fri, 14 Aug 2020 09:49:58 +0000
Message-ID: <95086.rc470526079@nixpkgs.nixlore.dev>
In-Reply-To: <95086.rc470505051@nixpkgs.nixlore.dev>
References: <95086@nixpkgs.nixlore.dev> <95086.rc470505051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95086#discussion_r470526079
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -100,6 +100,35 @@ ROCR_EXT_DIR=`nix-build '&lt;nixpkgs&gt;' --no-out-link -A rocm-runtime-ext`/lib
> [...]
> +         xlink:href="https://en.wikipedia.org/wiki/List_of_Intel_graphics_processing_units#Gen8">Intel
> +       Gen8 and later GPUs</link> are supported by the Intel NEO OpenCL
> +       runtime that is provided by the
> +       <package>intel-compute-runtime</package> package. For Gen7 GPUs,
> +       the deprecated Beignet runtime can be used, which is provided
> +       by the <package>beignet</package> package. The proprietary Intel
> +       OpenCL runtime, in the <package>intel-ocl</package> package, is
> +       an alternative for Gen7 GPUs.

Oh ok, so I'll again take a closer look. Since the GPU is integrated into the CPU I didn't really wonder that it showed the CPU.

Ok, so after #95168 with `intel-compute-runtime` my laptop shows "Intel(R) Gen9 HD Graphics NEO" in `clinfo`, so that looks good. With `intel-ocl` otoh it shows the CPU, so the statement seems correct!
