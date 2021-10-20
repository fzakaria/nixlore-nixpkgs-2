From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Wed, 20 Oct 2021 21:25:42 +0000
Message-ID: <142015.rc733157923@nixpkgs.nixlore.dev>
In-Reply-To: <142015.rc732173313@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev> <142015.rc732173313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#discussion_r733157923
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

Disabling `DRM_SIMPLEDRM` does not cause "needless" rebuilds. Only kernels 5.14+ will be rebuilt. Which will happen soon enough anyway because of routine kernel updates.

Though, moving `FB_SIMPLE` (as you didn't do, and I didn't suggest here) would indeed cause needless rebuilds, and it's okay to not change that as that would be a change compared to the current situation.

Thank you for the update.
