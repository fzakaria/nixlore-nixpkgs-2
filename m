From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: wrap binaries to add correct PATH
Date: Sun, 11 Jun 2023 19:08:58 +0000
Message-ID: <216666.rc1225900623@nixpkgs.nixlore.dev>
In-Reply-To: <216666.patch.9b2b680c4f27@nixpkgs.nixlore.dev>
References: <216666@nixpkgs.nixlore.dev> <216666.patch.9b2b680c4f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216666#discussion_r1225900623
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

Have you checked that `$0` is interpreted correctly? I believe `wrapProgram` breaks `$0` for non-binary executables. I suspect in this case it would only break the help output, showing e.g. `.ps2pdf-wrapped` instead of `ps2pdf`. But `$0` is also used to find the sibling executables.

(By the way, for many of these scripts, a single `substituteInPlace` of the entire block `GS_EXECUTABLE= ... GS_EXECUTABLE="$gs"` with `GS_EXECUTABLE='${out}/bin/gs'` is enough, and possibly more appropriate than a wrapper.)
