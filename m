From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Mon, 27 Jul 2020 12:24:00 +0000
Message-ID: <93946.rc460851558@nixpkgs.nixlore.dev>
In-Reply-To: <93946.rc460817589@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev> <93946.rc460817589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#discussion_r460851558
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation {
>    patches = [
>      ./missing-includes.patch # dev_t needs sys/stat.h, time_t needs time.h, etc.-- fixes build w/musl
>      ./opencl-install-dir.patch
> -    ./disk_cache-include-dri-driver-path-in-cache-key.patch

I did a somewhat thorough check.  All the dri and vulkan drivers have build-id.

`lib/dri/radeonsi_drv_video.so` does not have build-id, and does contain `si_disk_cache_create`.  I'm not sure if that's a problem.  None of the `_drv_video.so` libs or vdpau libs have build-id.

The problem with the cache key patch is that it only affects the actual disk cache keys, not other uses of `cache_uuid`, such as the one in radv.

I'd be happy just to merge a23c6888d399b291ba691e43028e1b295ad10efc while this gets investigated more.
