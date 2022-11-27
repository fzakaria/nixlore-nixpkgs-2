From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: enable DRM_HYPERV
Date: Sun, 27 Nov 2022 08:20:09 +0000
Message-ID: <203142.rc1032887127@nixpkgs.nixlore.dev>
In-Reply-To: <203142.patch.9c3dc3cfeb15@nixpkgs.nixlore.dev>
References: <203142@nixpkgs.nixlore.dev> <203142.patch.9c3dc3cfeb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203142#discussion_r1032887127
X-GitHub-Login: Tungsten842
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

Why not as a module like [arch](https://github.com/archlinux/svntogit-packages/blob/packages/linux/trunk/config#L6644) does?
