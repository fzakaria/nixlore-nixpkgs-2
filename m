From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Sat, 01 May 2021 08:40:22 +0000
Message-ID: <106031.rc624451300@nixpkgs.nixlore.dev>
In-Reply-To: <106031.patch.36e949f47bef@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev> <106031.patch.36e949f47bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#discussion_r624451300
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -16,7 +12,7 @@
>  with lib;
>  
>  let
> -  rootfsImage = pkgs.callPackage ../../../lib/make-ext4-fs.nix ({
> +  rootfsImage = pkgs.callPackage ../../../lib/make-f2fs-fs.nix ({

This PR is still changing the default FS without giving an option to choose the FS.

This is a blocker from my point of view. I would vote to keep keep the default `ext4` and add an option to choose f2fs.

Moreover, the PR contains mulriple other changes. Here are the other changes in this PR I was able to identify and believe can be split out:
- renaming `firmwareXYZ` options to `bootXYZ`
- changing the `populateRootCommands` option
- changing the `/boot/firmware` filesystem to `/boot`
- moving the auto-expand option to the `stage-1-init.sh` script (and adding the `autoExpand` option to the `filesystems` module)

Could you please create a PR where the only change is making the root FS type configurable? The other changes should go into individual PRs.
