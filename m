From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: fix cross-compilation
Date: Thu, 21 Jul 2022 23:40:21 +0000
Message-ID: <182133.rc927178805@nixpkgs.nixlore.dev>
In-Reply-To: <182133.patch.0a44f5469566@nixpkgs.nixlore.dev>
References: <182133@nixpkgs.nixlore.dev> <182133.patch.0a44f5469566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182133#discussion_r927178805
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
> @@ -51,7 +52,8 @@ stdenv.mkDerivation rec {
>  
>    makeFlags =
>      [ "ECHO_E_BIN_ECHO=echo" "ECHO_E_BIN_ECHO_E=echo" # No /bin/echo here.
> -    ] ++ lib.optional (embedScript != null) "EMBED=${embedScript}";
> +    ] ++ lib.optional (embedScript != null) "EMBED=${embedScript}"
> +      ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "CROSS=${stdenv.hostPlatform.config}-";

this should be `CROSS=${stdenv.cc.targetPrefix}`
