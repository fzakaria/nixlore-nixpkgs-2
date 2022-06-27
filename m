From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoc: 9.1.0 -> 10.2.0
Date: Mon, 27 Jun 2022 18:49:49 +0000
Message-ID: <179254.rc907696404@nixpkgs.nixlore.dev>
In-Reply-To: <179254.rc907680818@nixpkgs.nixlore.dev>
References: <179254@nixpkgs.nixlore.dev> <179254.rc907680818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179254#discussion_r907696404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -260,55 +254,58 @@ stdenv.mkDerivation rec {
> [...]
>          -e "s|^XMLLINT =.*|XMLLINT = '${libxml2.bin}/bin/xmllint'|" \
> -        -i a2x.py
> +        -i asciidoc/a2x.py
>    '') + ''
>      patchShebangs --host \
> -      asciidoc.py \
> -      a2x.py \
> +      asciidoc/asciidoc.py \

I removed `patchShebangs` cause it wasn't necessary.
Files in `lib/python3.10/site-packages/asciidoc` aren't marked executable anyway, so the shebang shouldn't matter.
