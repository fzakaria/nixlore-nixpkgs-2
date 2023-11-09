From: "sequencer" <sequencer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs
Date: Thu, 09 Nov 2023 06:35:23 +0000
Message-ID: <259725.rc1387544993@nixpkgs.nixlore.dev>
In-Reply-To: <259725.rc1371815291@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev> <259725.rc1371815291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725#discussion_r1387544993
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -60,13 +61,17 @@ stdenv.mkDerivation rec {
> [...]
> -    runHook postInstall
> +  # Only keep circt-related binaries in $bin/bin
> +  # Also note that bin/llvm-config may contain $dev string in its content, causing cycle references between $bin and $dev
> +  postInstall = ''
> +    mkdir -p $dev/bin bin-backup
> +    mv $bin/bin/{fir,hls}tool $bin/bin/circt-* bin-backup
> +    mv $bin/bin/* $dev/bin
> +    mv bin-backup/* $bin/bin

any progress here?
