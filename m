From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Wed, 04 May 2022 09:07:33 +0000
Message-ID: <171380.rc864605542@nixpkgs.nixlore.dev>
In-Reply-To: <171380.rc863744901@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev> <171380.rc863744901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#discussion_r864605542
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -235,6 +235,8 @@ let
>          };
>        } ../hooks/qmake-hook.sh;
>  
> +      inherit stdenv;

> Would be nice to investigate the cause of the rebuild, though, before deciding on an implementation.

I reviewed the `antimony` derivation. It looks like none of the transitive build inputs have changed. Also the closure (`nix-store -qR`) is identical (modulo the antimony drv itself).

What did change is the stdenv of the antimony drv, which is now the one from qt. This also makes sense: overwriting stdenv in the libsForQt514 scope will change what `libsForQt514.callPackage` passes.

So essentially, this change will cause packages built via `libsForQt.{callPackage,mkDerivation,...}` - and take `stdenv` - to receive the same stdenv, that qt uses. Arguably, this may be the more correct default .. any opinions on this?
