From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dbus: 1.12.20 -> 1.14.0
Date: Tue, 10 May 2022 19:01:22 +0000
Message-ID: <172367.rc869588636@nixpkgs.nixlore.dev>
In-Reply-To: <172367.patch.d538cef5a8d3@nixpkgs.nixlore.dev>
References: <172367@nixpkgs.nixlore.dev> <172367.patch.d538cef5a8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172367#discussion_r869588636
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -68,25 +52,26 @@ stdenv.mkDerivation rec {
> [...]
>      autoreconfHook
>      autoconf-archive
>      pkg-config
>      docbook_xml_dtd_44
>      docbook-xsl-nons
>      xmlto
> -  ];
> +  ] ++ lib.optional enableSystemd systemd;

Won’t this cause build systemd to be used instead of host one in the service file?
