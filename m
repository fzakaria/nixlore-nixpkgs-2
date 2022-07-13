From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: fix failing evaluation on platforms other than x86_64-linux
Date: Wed, 13 Jul 2022 17:33:44 +0000
Message-ID: <181360.rc920339550@nixpkgs.nixlore.dev>
In-Reply-To: <181360.rc920319711@nixpkgs.nixlore.dev>
References: <181360@nixpkgs.nixlore.dev> <181360.rc920319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181360#discussion_r920339550
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -29,7 +29,7 @@ let
>    common = { pname, versions, untarDir ? "${pname}-${version}", hash, jdk, openssl ? null, nativeLibs ? [ ], libPatches ? "", tests }:
>      stdenv.mkDerivation rec {
>        inherit pname jdk libPatches untarDir openssl;
> -      version = versions.${stdenv.system};
> +      version = (attrByPath [ stdenv.system ] versions.x86_64-linux versions);

Yes, this is better. Updating.
