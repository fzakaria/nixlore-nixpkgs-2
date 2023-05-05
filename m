From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Fri, 05 May 2023 00:35:25 +0000
Message-ID: <229786.rc1185622053@nixpkgs.nixlore.dev>
In-Reply-To: <229786.rc1184526647@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev> <229786.rc1184526647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#discussion_r1185622053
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

After digging into it some more, what appears to be happening is `codesign` is leaking from the bootstrap tools via derivations (such as `coreutils` or `clang-unwrapped`) that just link the tools `bin` to `$out/bin`, and that’s what the LLVM build is finding instead of the one that’s built in stage 1.
