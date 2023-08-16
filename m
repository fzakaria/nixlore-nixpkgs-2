From: "jaduff" <jaduff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflinuxprint: init at 1.1.3-4
Date: Wed, 16 Aug 2023 13:32:15 +0000
Message-ID: <245727.rc1295905263@nixpkgs.nixlore.dev>
In-Reply-To: <245727.rc1278542022@nixpkgs.nixlore.dev>
References: <245727@nixpkgs.nixlore.dev> <245727.rc1278542022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245727#discussion_r1295905263
X-GitHub-Login: jaduff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fflinuxprint/default.nix b/pkgs/misc/cups/drivers/fflinuxprint/default.nix
> @@ -0,0 +1,68 @@
> +{ stdenv, lib, fetchurl, dpkg, autoPatchelfHook, cups }:
> +let
> +  debPlatform =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
> +    else if stdenv.hostPlatform.system == "i686-linux" then "i386"
> +         else throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +in
> +stdenv.mkDerivation rec {

Ok I think I've done that.
