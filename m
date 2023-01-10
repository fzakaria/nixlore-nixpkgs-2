From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Tue, 10 Jan 2023 15:28:13 +0000
Message-ID: <209371.rc1065923782@nixpkgs.nixlore.dev>
In-Reply-To: <209371.patch.88f36d269484@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev> <209371.patch.88f36d269484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#discussion_r1065923782
X-GitHub-Login: Mindavi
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

Why is the space important?
