From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 22:06:55 +0000
Message-ID: <116544.rc595573670@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.e03dde82a74b@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.e03dde82a74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595573670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -12,8 +12,25 @@
> [...]
>  }:
>  
> +let
> +  # Add two patches to fix compile errors with wlroots 0.13:
> +  totalPatches = patches ++ [
> +    # Fix the renamed constant WLR_KEY_PRESSED => WL_KEYBOARD_KEY_STATE_PRESSED
> +    (fetchpatch {
> +      url = "https://github.com/djpohly/dwl/pull/66.patch";

Please don't fetch PRs but commits instead.
