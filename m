From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemacs: fix cross-compilation
Date: Thu, 19 Jan 2023 15:57:36 +0000
Message-ID: <209417.rc1081478591@nixpkgs.nixlore.dev>
In-Reply-To: <209417.patch.782214c515e9@nixpkgs.nixlore.dev>
References: <209417@nixpkgs.nixlore.dev> <209417.patch.782214c515e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209417#discussion_r1081478591
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
> @@ -9,12 +15,42 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optionals (!enableX11) [
> +    "--disable-x11"
> +  ];
> +
> +  makeFlags = [
> +    # is actually used as BUILD_CC
> +    "HOST_CC=${buildPackages.stdenv.cc}/bin/cc"
> +    "CC=${stdenv.cc.targetPrefix}cc"

upstream assumes gcc
