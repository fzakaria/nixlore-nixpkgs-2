From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Fri, 23 Apr 2021 03:20:29 +0000
Message-ID: <119904.rc618911940@nixpkgs.nixlore.dev>
In-Reply-To: <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev> <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#discussion_r618911940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +      --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
> +                "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
> +    substituteInPlace documentation/v84/drbdsetup.xml \
> +      --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
> +                "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
> +    substituteInPlace documentation/v84/drbd.conf.xml \
> +      --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
> +                "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"

This could be simplified with for f in; do .. done.
