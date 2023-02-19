From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: fix cross compilation
Date: Sun, 19 Feb 2023 23:08:50 +0000
Message-ID: <216613.rc1111340441@nixpkgs.nixlore.dev>
In-Reply-To: <216613.rc1110675261@nixpkgs.nixlore.dev>
References: <216613@nixpkgs.nixlore.dev> <216613.rc1110675261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216613#discussion_r1111340441
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
> @@ -53,6 +53,7 @@ rustPlatform.buildRustPackage rec {
>      wrapProgram $out/bin/broot \
>        --set BR_INSTALL no
>  
> +  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
>      # Install shell function for bash.
>      $out/bin/broot --print-shell-function bash > br.bash

Luckily we have makeBinaryWrapper
