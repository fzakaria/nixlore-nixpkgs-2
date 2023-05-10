From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Wed, 10 May 2023 07:24:23 +0000
Message-ID: <229786.rc1189465404@nixpkgs.nixlore.dev>
In-Reply-To: <229786.rc1184526647@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev> <229786.rc1184526647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#discussion_r1189465404
X-GitHub-Login: reckenrode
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

I fixed the issue with codesign as part of the bigger refactor.
