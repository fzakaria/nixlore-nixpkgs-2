From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Sat, 30 Jul 2022 19:11:44 +0000
Message-ID: <183949.rc933878692@nixpkgs.nixlore.dev>
In-Reply-To: <183949.patch.c9186a15a535@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev> <183949.patch.c9186a15a535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#discussion_r933878692
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
> @@ -19,26 +19,67 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace bin/9c \
>        --replace 'which uniq' '${which}/bin/which uniq'
> +    ed -sE INSTALL <<EOF

Lemme see if I understood it.

Are you using `ed` only to patch the INSTALL script?
Why not to use `sed` or even `awk` (from stdenv)?
