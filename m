From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Sun, 03 Sep 2023 16:20:31 +0000
Message-ID: <253113.rc1314283860@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314265511@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314265511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314283860
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,65 @@
> +{ lib, fetchurl, stdenv, wrapGAppsHook, dpkg, autoPatchelfHook,
> +  glibc, gcc-unwrapped, nss, libdrm, mesa, alsa-lib, xdg-utils, systemd }:
> +let
> +  pname = "ticktick";
> +  version = "1.0.80";
> +
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then

Was largely following `skypeforlinux`'s approach as an example of doing it with a DEB package, happy to remove it if it's not necessary.
