From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dbus: 1.12.20 -> 1.14.0
Date: Tue, 10 May 2022 19:44:49 +0000
Message-ID: <172367.rc869621063@nixpkgs.nixlore.dev>
In-Reply-To: <172367.rc869588636@nixpkgs.nixlore.dev>
References: <172367@nixpkgs.nixlore.dev> <172367.rc869588636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172367#discussion_r869621063
X-GitHub-Login: Artturin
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

yeah, i now defined it manually like the docs say https://cgit.freedesktop.org/dbus/dbus/tree/configure.ac#n1027
