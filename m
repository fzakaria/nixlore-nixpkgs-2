From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: support static compilation
Date: Sat, 22 Aug 2020 17:25:57 +0000
Message-ID: <96014.rc475112010@nixpkgs.nixlore.dev>
In-Reply-To: <96014.patch.bb9c1e548319@nixpkgs.nixlore.dev>
References: <96014@nixpkgs.nixlore.dev> <96014.patch.bb9c1e548319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96014#discussion_r475112010
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -69,11 +74,7 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = stdenv.lib.optionals stdenv.hostPlatform.isMusl [
> -    (fetchpatch {
> -      name = "fix-stdio-usage.patch";
> -      url = "https://git.alpinelinux.org/aports/plain/main/lvm2/fix-stdio-usage.patch?h=3.7-stable&id=31bd4a8c2dc00ae79a821f6fe0ad2f23e1534f50";
> -      sha256 = "0m6wr6qrvxqi2d2h054cnv974jq1v65lqxy05g1znz946ga73k3p";
> -    })
> +    ./fix-stdio-usage.patch

The patch did not apply cleanly, I vendored it
