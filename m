From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Sat, 11 Feb 2023 16:27:10 +0000
Message-ID: <215844.rc1103655133@nixpkgs.nixlore.dev>
In-Reply-To: <215844.rc1103654045@nixpkgs.nixlore.dev>
References: <215844@nixpkgs.nixlore.dev> <215844.rc1103654045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215844#discussion_r1103655133
X-GitHub-Login: Ericson2314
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

That one is actually not an error, see the let binding above -- it is sort of half converted to use `pname` and `version`. It should be fully converted but in a second PR I think so this one stays no rebuilds.
