From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Mon, 27 Jul 2020 13:40:18 +0000
Message-ID: <93946.rc460896801@nixpkgs.nixlore.dev>
In-Reply-To: <93946.rc460817589@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev> <93946.rc460817589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#discussion_r460896801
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

This seems to be the only driver that still uses timestamps directly:

https://gitlab.freedesktop.org/mesa/mesa/-/blob/master/src/freedreno/vulkan/tu_device.c#L61
