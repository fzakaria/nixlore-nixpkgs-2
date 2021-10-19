From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Tue, 19 Oct 2021 19:17:45 +0000
Message-ID: <142015.rc732173313@nixpkgs.nixlore.dev>
In-Reply-To: <142015.patch.2ef28fb77d9f@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev> <142015.patch.2ef28fb77d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#discussion_r732173313
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -884,7 +884,9 @@ let
>        # Many ARM SBCs hand off a pre-configured framebuffer.
>        # This always can can be replaced by the actual native driver.
>        # Keeping it a built-in ensures it will be used if possible.
> +      # On 5.14 this conflicts with DRM_SIMPLEDRM.
>        FB_SIMPLE = yes;
> +      DRM_SIMPLEDRM = whenAtLeast "5.14" no;

We should reduce discrepancies between platforms as much as we can.

Let's disable `DRM_SIMPLEDRM` on all platforms, so we can enable it (and SYSFB later) at the same time on all platforms.
