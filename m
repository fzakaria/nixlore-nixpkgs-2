From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: wrap binaries to add correct PATH
Date: Sun, 25 Jun 2023 20:19:29 +0000
Message-ID: <216666.rc1241280485@nixpkgs.nixlore.dev>
In-Reply-To: <216666.rc1225900623@nixpkgs.nixlore.dev>
References: <216666@nixpkgs.nixlore.dev> <216666.rc1225900623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216666#discussion_r1241280485
X-GitHub-Login: xworld21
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

> Substituting `GS_EXECUTABLE='${out}/bin/gs'` seems not enough because we also need to bind some PATH from coreutils, gawk.

I meant, for quite a few scripts, the only coreutils usage is around `GS_EXECUTABLE`, so if you patch that away, there is no need for a wrapper. Other scripts do use gawk, basename, etc. so I agree with wrapping for those of course.
