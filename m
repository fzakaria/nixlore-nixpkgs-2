From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Wed, 10 Mar 2021 23:12:57 +0000
Message-ID: <115841.rc591941001@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.4399eede42a3@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.4399eede42a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r591941001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -68,21 +68,18 @@ stdenv.mkDerivation rec {
> [...]
> +    version = "eae8e06eee6e93e59139cf4d06e8414f681e20c9";
> +  in lib.optionals stdenv.hostPlatform.isMusl [
>      (fetchpatch {
>        name = "fix-stdio-usage.patch";
> -      url = "https://git.alpinelinux.org/aports/plain/main/lvm2/fix-stdio-usage.patch?h=3.7-stable&id=31bd4a8c2dc00ae79a821f6fe0ad2f23e1534f50";
> -      sha256 = "0m6wr6qrvxqi2d2h054cnv974jq1v65lqxy05g1znz946ga73k3p";
> +      url = "https://git.alpinelinux.org/aports/plain/main/lvm2/fix-stdio-usage.patch?id=${version}";
> +      sha256 = "sha256-YNKMmyrbK69N9uGMP+sJ4CMhOqCxthZ/Fg8O+1jMSWI=";

This requires special attention when updating.
