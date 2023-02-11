From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Sat, 11 Feb 2023 19:52:42 +0000
Message-ID: <215844.rc1103687357@nixpkgs.nixlore.dev>
In-Reply-To: <215844.rc1103654045@nixpkgs.nixlore.dev>
References: <215844@nixpkgs.nixlore.dev> <215844.rc1103654045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215844#discussion_r1103687357
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/libgnome-keyring/default.nix b/pkgs/desktops/gnome/core/libgnome-keyring/default.nix
> @@ -1,14 +1,16 @@
> [...]
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
> -    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
> +    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";

I must have read it too quickly then.
