From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlto: fix build with clang 16
Date: Sat, 01 Jul 2023 04:39:22 +0000
Message-ID: <240644.rc1248473878@nixpkgs.nixlore.dev>
In-Reply-To: <240644.rc1247960946@nixpkgs.nixlore.dev>
References: <240644@nixpkgs.nixlore.dev> <240644.rc1247960946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240644#discussion_r1248473878
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -23,7 +26,7 @@ stdenv.mkDerivation rec {
>  
>    # `libxml2' provides `xmllint', needed at build-time and run-time.
>    # `libxslt' provides `xsltproc', used by `xmlto' at run-time.
> -  nativeBuildInputs = [ makeWrapper getopt ];
> +  nativeBuildInputs = [ makeWrapper flex getopt ];

The patch changes a `.l` file, so `flex` needs to be run again.

This issue is actually fixed upstream, but there hasn’t been a release. I’ve pushed an updated PR that uses the commits from upstream instead of vendoring the patch.
