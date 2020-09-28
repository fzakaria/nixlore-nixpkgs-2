From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Mon, 28 Sep 2020 22:24:59 +0000
Message-ID: <99043.rc496269609@nixpkgs.nixlore.dev>
In-Reply-To: <99043.patch.af8409fc0a7b@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev> <99043.patch.af8409fc0a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#discussion_r496269609
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -17,34 +17,38 @@ let
> [...]
> +    darwin.developer_cmds # needed for rpcgen
>    ];
>  
> -  nativeBuildInputs = [ makeWrapper pkgconfig docutils rpcsvc-proto ]
> -    ++ optionals (!buildFromTarball) [ autoreconfHook ];
>    buildInputs = [
>      libxml2 gnutls perl python2 readline gettext libtasn1 libgcrypt yajl
> -    libxslt xhtml1 perlPackages.XMLXPath curl libpcap glib dbus libtirpc

Note to reviewers: `libtirpc` is only needed on Linux so I moved it to the `optionals stdenv.isLinux` section below.
