From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdo: use upstream platforms
Date: Thu, 18 May 2023 06:33:15 +0000
Message-ID: <232275.rc1197444499@nixpkgs.nixlore.dev>
In-Reply-To: <232275.rc1196198512@nixpkgs.nixlore.dev>
References: <232275@nixpkgs.nixlore.dev> <232275.rc1196198512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232275#discussion_r1197444499
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vdo/default.nix b/pkgs/os-specific/linux/vdo/default.nix
> @@ -57,7 +57,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://github.com/dm-vdo/vdo";
>      description = "A set of userspace tools for managing pools of deduplicated and/or compressed block storage";
> -    platforms = platforms.linux;
> +    # platforms are defined in https://github.com/dm-vdo/vdo/blob/master/utils/uds/atomicDefs.h
> +    platforms = ["x86_64-linux" "aarch64-linux" "s390-linux" "powerpc64-linux" "powerpc64le-linux"];

Fixed, thanks!
