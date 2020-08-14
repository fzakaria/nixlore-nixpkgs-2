From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for Intel GPUs
Date: Fri, 14 Aug 2020 09:42:39 +0000
Message-ID: <95086.rc470522575@nixpkgs.nixlore.dev>
In-Reply-To: <95086.rc470505051@nixpkgs.nixlore.dev>
References: <95086@nixpkgs.nixlore.dev> <95086.rc470505051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95086#discussion_r470522575
X-GitHub-Login: danieldk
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

I am wondering, rereading your clinfo output, if that isn’t actually their CPU implementation. The device name is the CPU and not the GPU, plus the listed device type is CPU. Their doc states supporting only 7th gen GPUs:

https://software.intel.com/content/www/us/en/develop/tools/opencl-sdk.html

(If this is the right documentation, the Intel site is confusing...)
