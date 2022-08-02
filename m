From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Tue, 02 Aug 2022 21:28:09 +0000
Message-ID: <183949.rc936041894@nixpkgs.nixlore.dev>
In-Reply-To: <183949.rc933878692@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev> <183949.rc933878692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#discussion_r936041894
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

I have mixed feelings about this.
I know almost nothing about ed syntax, and so to me it looks as clumsy as a typical sed one-liner.
