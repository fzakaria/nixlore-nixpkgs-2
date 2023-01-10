From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Tue, 10 Jan 2023 16:06:36 +0000
Message-ID: <209371.rc1065970236@nixpkgs.nixlore.dev>
In-Reply-To: <209371.rc1065923782@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev> <209371.rc1065923782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#discussion_r1065970236
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -40,12 +41,12 @@ stdenv.mkDerivation rec {
> [...]
> +  ''
> +  # run gzip with "-n" when $GZIP_NO_TIMESTAMPS (set by stdenv's setup.sh) is set to stop gzip from adding timestamps
>    # to archive headers: https://github.com/NixOS/nixpkgs/issues/86348
> -  setupHook = writeText "setup-hook" ''
> -    export GZIP="-n"
> +  + ''
> +    wrapProgram $out/bin/gzip \
> +      --add-flags "\''${GZIP_NO_TIMESTAMPS:+-n }" # the space after -n is important

echo didn't output -n but that was just because echo though -n was its own flag

removed the space and confirmed that it works with `strace` and then grepping for -n
