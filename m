From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: fix musl patches
Date: Tue, 10 Aug 2021 12:50:23 +0000
Message-ID: <133338.rc685985348@nixpkgs.nixlore.dev>
In-Reply-To: <133338.rc685866950@nixpkgs.nixlore.dev>
References: <133338@nixpkgs.nixlore.dev> <133338.rc685866950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133338#discussion_r685985348
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -67,23 +67,14 @@ stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch {
> -      name = "fix-stdio-usage.patch";
> -      url = "https://git.alpinelinux.org/aports/plain/main/lvm2/fix-stdio-usage.patch?h=3.7-stable&id=31bd4a8c2dc00ae79a821f6fe0ad2f23e1534f50";
> -      sha256 = "0m6wr6qrvxqi2d2h054cnv974jq1v65lqxy05g1znz946ga73k3p";
> -    })
> +  patches = [
> +    # Musl fixes from Alpine.
> +    ./fix-stdio-usage.patch

Alright :+1:

I also meant to ask/say that if this was conditional, we could just go directly to master with it.

I've been trying to always test this when updating/modifying lvm2, but iirc it was mostly broken on master already and I don't use musl myself, so I didn't fix it. Sorry if I broke this.

Anyways, lets go ahead with this then. Is there a musl team or can I ping you if I run into problems with this in the future?
