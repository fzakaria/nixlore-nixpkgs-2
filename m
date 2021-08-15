From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel2200BGFirmware: less fixed-output derivation
Date: Sun, 15 Aug 2021 10:02:06 +0000
Message-ID: <134115.rc689064065@nixpkgs.nixlore.dev>
In-Reply-To: <134115.patch.9eaf3c4c661b@nixpkgs.nixlore.dev>
References: <134115@nixpkgs.nixlore.dev> <134115.patch.9eaf3c4c661b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134115#discussion_r689064065
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/intel2200BGFirmware/default.nix b/pkgs/os-specific/linux/firmware/intel2200BGFirmware/default.nix
> @@ -1,18 +1,28 @@
> -{ lib, fetchzip }:
> +{ stdenv
> +, lib
> +, fetchurl }:
>  
>  let version = "3.1"; in

Either remove this line or use `inherit version;` with a non rec set below. Probably missed this when cleaning up?
