From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Thu, 04 May 2023 04:20:08 +0000
Message-ID: <229786.rc1184526647@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#discussion_r1184526647
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/unpack-bootstrap-tools-aarch64.sh b/pkgs/stdenv/darwin/unpack-bootstrap-tools-aarch64.sh
> @@ -7,12 +7,22 @@ $bzip2 -d < $tarball | (cd $out && $cpio -i)
> [...]
> +# This can be removed once bootstrapTools is updated with a newer codesign.
> +mv $out/bin/codesign $out/bin/.codesign-wrapped
> +
> +cat <<CODESIGN > $out/bin/codesign
> +#!/$out/bin/bash
> +$out/bin/.codesign-wrapped "\${@/--sign/-s}"
> +CODESIGN
> +chmod a+x $out/bin/codesign

@reckenrode I think you mentioned (on Matrix) trying to build and use the newer `sigtool` instead of using `sigtool` from bootstrap; do you remember why that didn't work?
