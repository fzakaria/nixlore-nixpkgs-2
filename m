From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 20.2.4 -> 20.3.1
Date: Thu, 03 Dec 2020 22:10:46 +0000
Message-ID: <105817.rc535680719@nixpkgs.nixlore.dev>
In-Reply-To: <105817.patch.af9f917ce1fa@nixpkgs.nixlore.dev>
References: <105817@nixpkgs.nixlore.dev> <105817.patch.af9f917ce1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105817#discussion_r535680719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -58,38 +58,7 @@ stdenv.mkDerivation {
>      ./missing-includes.patch # dev_t needs sys/stat.h, time_t needs time.h, etc.-- fixes build w/musl
>      ./opencl-install-dir.patch
>      ./disk_cache-include-dri-driver-path-in-cache-key.patch
> -  ]
> -    ++ lib.optionals stdenv.hostPlatform.isMusl [
> -      # Fix `-Werror=int-conversion` pthread warnings on musl.
> -      # TODO: Remove when https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/6121 is merged and available
> -      (fetchpatch {

Please remove fetchpatch from inputs.
