From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: support cross-compile for armv7l and aarch64
Date: Tue, 31 Jan 2023 10:01:50 +0000
Message-ID: <213609.rc1091702970@nixpkgs.nixlore.dev>
In-Reply-To: <213609.patch.f9a1d83cdbf4@nixpkgs.nixlore.dev>
References: <213609@nixpkgs.nixlore.dev> <213609.patch.f9a1d83cdbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213609#discussion_r1091702970
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -1,6 +1,8 @@
>  { stdenv, lib, fetchFromGitHub, fetchpatch, protobuf, protobufc, asciidoc, iptables
>  , xmlto, docbook_xsl, libpaper, libnl, libcap, libnet, pkg-config, iproute2
> -, which, python3, makeWrapper, docbook_xml_dtd_45, perl, nftables, libbsd }:
> +, which, python3, makeWrapper, docbook_xml_dtd_45, perl, nftables, libbsd
> +, buildPackages, buildPlatform, targetPlatform

Top-level buildPlatform and targetPlatform are deprecated, use  `stdenv.xPlatform`
