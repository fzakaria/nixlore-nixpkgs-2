From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lowdown: fix aarch64-darwin by removing deprecated sandbox
Date: Sun, 30 May 2021 23:31:09 +0000
Message-ID: <125004.rc642143621@nixpkgs.nixlore.dev>
In-Reply-To: <125004.patch.47c2be0ad02b@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev> <125004.patch.47c2be0ad02b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004#discussion_r642143621
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -24,12 +24,20 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = lib.optionalString (stdenv.isDarwin && !stdenv.isAarch64) ''
>      mv $lib/lib/liblowdown.{so,dylib}
>    '';
>  
>    patches = lib.optional (!stdenv.hostPlatform.isStatic) ./shared.patch;
>  
> +  patchPhase = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +    substituteInPlace main.c \

You should be able to set `HAVE_SANDBOX_INIT=0` in `configure.local` instead which I'd prefer as it is the intended way setting this (and doesn't require us to touch the real source code).
