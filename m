From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Mon, 27 Jul 2020 11:14:04 +0000
Message-ID: <93946.rc460817589@nixpkgs.nixlore.dev>
In-Reply-To: <93946.patch.ff4481bada95@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev> <93946.patch.ff4481bada95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#discussion_r460817589
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation {
>    patches = [
>      ./missing-includes.patch # dev_t needs sys/stat.h, time_t needs time.h, etc.-- fixes build w/musl
>      ./opencl-install-dir.patch
> -    ./disk_cache-include-dri-driver-path-in-cache-key.patch

We should check carefully if this patch is indeed not required anymore. From a quick look at the source-code it looks ok, but I haven't checked all drivers yet. Some still refer to the parameter as `*timestamp` (inconsistently even `src/util/disk_cache.h`) while using the build-id.

I guess I'm mainly concerned since https://github.com/NixOS/nixpkgs/issues/91145 apparently didn't affect all drivers.
