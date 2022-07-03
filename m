From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Sun, 03 Jul 2022 20:11:31 +0000
Message-ID: <165188.rc912531885@nixpkgs.nixlore.dev>
In-Reply-To: <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev> <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#discussion_r912531885
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -139,9 +142,54 @@ in
> [...]
> +    hardware.nvidia.prime.reverse_sync.enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Warning: This feature is relatively new, depending on your system this might
> +        work poorly. AMD support, especially so.
> +        See: https://forums.developer.nvidia.com/t/the-all-new-outputsink-feature-aka-reverse-prime/129828
> +

I am not sure about this warning. We generally end up never updating those module descriptions, so I would remove this because the tendency is that eventually NVIDIA will fix their drivers (at least, I hope so).

This is better documented in our Wiki.
