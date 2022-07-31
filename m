From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Sun, 31 Jul 2022 16:05:13 +0000
Message-ID: <183949.rc934007346@nixpkgs.nixlore.dev>
In-Reply-To: <183949.rc933878692@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev> <183949.rc933878692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#discussion_r934007346
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
> @@ -19,26 +19,67 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace bin/9c \
>        --replace 'which uniq' '${which}/bin/which uniq'
> +    ed -sE INSTALL <<EOF

For one, sed and awk both have significantly clumsier and less readable equivalents for `/^if.* = Darwin/+;/^fi/-c`, i.e. “replace the contents between but not including the `if` statement for Darwin”. I was hesitant at first, but I checked, and ed has precedent in nixpkgs; it's even used in quite crucial places like xorg and chromium.
