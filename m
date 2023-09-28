From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix invalid gentoo/distfiles urls
Date: Thu, 28 Sep 2023 14:18:59 +0000
Message-ID: <257808.rc1340229805@nixpkgs.nixlore.dev>
In-Reply-To: <257808.rc1340137312@nixpkgs.nixlore.dev>
References: <257808@nixpkgs.nixlore.dev> <257808.rc1340137312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257808#discussion_r1340229805
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "2.10";
>  
>    src = fetchurl {
> -    url = "mirror://gentoo/distfiles/${pname}-${version}.tar.xz";
> +    url = "mirror://gentoo/distfiles/e8/${pname}-${version}.tar.xz";

Sure.  Note, however, that I don't know why those recipes were pointing to Gentoo in the first place.

 1. I can switch `net-tools` to `mirror://sourceforge/${pname}/${pname}-${version}.tar.xz`.

 2. For `mtx`, there is `mirror://sourceforge/${pname}/${pname}-stable/${version}/${pname}-${version}.tar.gz`—and I suppose the `-stable` is not a problem in practice.

 3. It seems that `vlan`'s website is `http://vlan.sourcearchive.com`, but I cannot reach it right now.  The URL used by [the OpenEmbedded package](https://github.com/openembedded/meta-openembedded/blob/master/meta-networking/recipes-connectivity/vlan/vlan_1.9.bb) is not a huge improvement:

    https://launchpad.net/ubuntu/+archive/primary/+sourcefiles/vlan/1.9-3ubuntu10.6/${BPN}_${PV}.orig.tar.gz

    (It also seems that the "directory" is directly browsable.)

    ... but I just found https://www.candelatech.com/~greear/vlan.html, which seems to be the developer's home page, and seems to be good.

 4. As for `pax-utils`, the [OE package](https://github.com/openembedded/meta-openembedded/blob/master/meta-oe/recipes-devtools/pax-utils/pax-utils_1.3.3.bb) points to a "dev" page:

    https://dev.gentoo.org/~vapier/dist/pax-utils-${PV}.tar.xz

    (That URL only depends on the upstream version number, but they lag behind at 1.3.3.)

I can refresh the patch with 1, 2 and 3.  Any idea for 4?
