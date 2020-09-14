From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Mon, 14 Sep 2020 12:41:08 +0000
Message-ID: <97972.rc487880098@nixpkgs.nixlore.dev>
In-Reply-To: <97972.patch.9a3190a960b9@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev> <97972.patch.9a3190a960b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#discussion_r487880098
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  mesonFlags = [
> +    "-Dsystemdsystemunitdir=./lib/systemd/system"
> +    "-Dgtk_doc=true"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace docs/meson.build \
> +      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"

This should not be necessary, it should be picked up automatically from `$XMLCATALOG` variable set by `findXmlPackages` setup hook.
