From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: fix musl patches
Date: Tue, 10 Aug 2021 12:28:26 +0000
Message-ID: <133338.rc685968804@nixpkgs.nixlore.dev>
In-Reply-To: <133338.rc685866950@nixpkgs.nixlore.dev>
References: <133338@nixpkgs.nixlore.dev> <133338.rc685866950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133338#discussion_r685968804
X-GitHub-Login: alyssais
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

Conditionally applied patches mean increased maintenance burden.  It's the reason these patches were able to bitrot in the first place.  This PR is to staging, where there's almost always a full stdenv rebuild anyway, so it doesn't matter at all whether it's a no-op.
