From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix static build
Date: Sun, 28 Nov 2021 11:40:58 +0000
Message-ID: <147600.rc757883866@nixpkgs.nixlore.dev>
In-Reply-To: <147600.rc757787505@nixpkgs.nixlore.dev>
References: <147600@nixpkgs.nixlore.dev> <147600.rc757787505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147600#discussion_r757883866
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -123,4 +123,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    passthru.version = version;
> -}
> +} // lib.optionalAttrs stdenv.hostPlatform.isStatic {

Fixed.
No, this way isn't specific to static compilation thus the nix conditionnal otherwise it would also disable tests on non-static builds.
