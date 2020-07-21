From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about Vulkan drivers
Date: Tue, 21 Jul 2020 16:06:07 +0000
Message-ID: <93591.rc458214912@nixpkgs.nixlore.dev>
In-Reply-To: <93591.patch.350f1d64af88@nixpkgs.nixlore.dev>
References: <93591@nixpkgs.nixlore.dev> <93591.patch.350f1d64af88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93591#discussion_r458214912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -101,4 +101,89 @@ ROCR_EXT_DIR=`nix-build '&lt;nixpkgs&gt;' --no-out-link -A rocm-runtime-ext`/lib
> [...]
> +    </para>
> +
> +    <para>
> +      Similar to OpenCL, Vulkan drivers are loaded through the <emphasis>Installable Client
> +      Driver</emphasis> (ICD) mechanism. ICD files for Vulkan are json files that specify
> +      the path to the driver library and the supported Vulkan version. All successfully
> +      loaded drivers are exposed to the application as different GPUs.
> +      In NixOS, there are two ways to make ICD files visible to Vulkan applications.

You hint that there's two ways, but do a deep dive into the first option immediately. Might be nice to give a small indication as what both options are, then have the more detail explanations after.
```suggestion
      In NixOS, there are two ways to make ICD files visible to Vulkan applications: an 
      environment variable, and a module option. The first is through the ...
```
