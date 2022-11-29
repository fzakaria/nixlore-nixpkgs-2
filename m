From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: enable DRM_HYPERV
Date: Tue, 29 Nov 2022 05:53:05 +0000
Message-ID: <203142.rc1034326479@nixpkgs.nixlore.dev>
In-Reply-To: <203142.rc1032887127@nixpkgs.nixlore.dev>
References: <203142@nixpkgs.nixlore.dev> <203142.rc1032887127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203142#discussion_r1034326479
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -303,6 +303,8 @@ let
>        # Intel GVT-g graphics virtualization supports 64-bit only
>        DRM_I915_GVT = whenAtLeast "4.16" yes;
>        DRM_I915_GVT_KVMGT = whenAtLeast "4.16" module;
> +      # Enable Hyper-V Synthetic DRM Driver
> +      DRM_HYPERV = whenAtLeast "5.14" yes;

That's originally what I had and then I switched it before I sent. I think a module is probably appropriate, though I was somewhat following some other video drivers in here that are set to "yes".

I switched it back to being a module, that's probably appropriate. Someone could add this to the hyperv-image modules.
