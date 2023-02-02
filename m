From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: add glibc debug symbols to debug dirs
Date: Thu, 02 Feb 2023 15:19:21 +0000
Message-ID: <171856.rc1094671581@nixpkgs.nixlore.dev>
In-Reply-To: <171856.patch.d63dfd80c387@nixpkgs.nixlore.dev>
References: <171856@nixpkgs.nixlore.dev> <171856.patch.d63dfd80c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171856#discussion_r1094671581
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -40,7 +41,8 @@ in stdenv.mkDerivation rec {
>      chmod +x $out/share/pwndbg/gdbinit.py
>      makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
>        --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
> -      --set NIX_PYTHONPATH ${pythonPath}
> +      --set NIX_PYTHONPATH ${pythonPath} \
> +      --prefix NIX_DEBUG_INFO_DIRS : ${glibc.debug}/lib/debug

the debug output is only created on https://github.com/NixOS/nixpkgs/blob/385ea92713cc98967be6c2bd47c951da3e07bf45/pkgs/stdenv/generic/make-derivation.nix#L173

make this conditional with `lib.elem "debug" glibc.outputs` and it'll work
