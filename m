From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: wrap binaries to add correct PATH
Date: Wed, 14 Jun 2023 15:59:07 +0000
Message-ID: <216666.rc1229853836@nixpkgs.nixlore.dev>
In-Reply-To: <216666.rc1225900623@nixpkgs.nixlore.dev>
References: <216666@nixpkgs.nixlore.dev> <216666.rc1225900623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216666#discussion_r1229853836
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -139,7 +145,23 @@ stdenv.mkDerivation rec {
> [...]
> -  preFixup = lib.optionalString stdenv.isDarwin ''
> +  preFixup = ''
> +    for bin in $out/bin/{eps2eps,gsbj,gsdj,gsdj500,gslj,gslp,gsnd,printafm,pphs,pdf2ps} $out/bin/pf* ; do
> +      wrapProgram $bin --prefix PATH : ${lib.makeBinPath [ coreutils ]}
> +    done
> +
> +    for bin in $out/bin/ps2* ; do
> +      wrapProgram $bin --prefix PATH : ${lib.makeBinPath [ coreutils ]}:$out/bin

Yes, help output is showing `.ps2pdf-wrapped` since it is using `basename $0`.

Substituting `GS_EXECUTABLE='${out}/bin/gs'` seems not enough because we also need to bind some PATH from coreutils, gawk.
