From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix static build
Date: Sat, 27 Nov 2021 14:35:28 +0000
Message-ID: <147600.rc757787505@nixpkgs.nixlore.dev>
In-Reply-To: <147600.patch.eee1840f29a7@nixpkgs.nixlore.dev>
References: <147600@nixpkgs.nixlore.dev> <147600.patch.eee1840f29a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147600#discussion_r757787505
X-GitHub-Login: symphorien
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

usually this would be done with:
`prepatch = lib.optionalString stdenv.hostPlatform.isStatic ''shell code"` instead of using `//`.
With `//` is someone adds a prePatch phase at line 34, it would be silently ignored.

Also is this way of disabling tests specific of static compilation or all cross ?
