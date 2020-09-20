From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_netpbm:_10.89.1_=E2=86=92_10.91.2?=
Date: Sun, 20 Sep 2020 20:44:16 +0000
Message-ID: <97045.rc491732342@nixpkgs.nixlore.dev>
In-Reply-To: <97045.patch.46cf3b84b1f0@nixpkgs.nixlore.dev>
References: <97045@nixpkgs.nixlore.dev> <97045.patch.46cf3b84b1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97045#discussion_r491732342
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
> @@ -40,14 +42,25 @@ stdenv.mkDerivation {
> [...]
> +  STRIPPROG = "${stdenv.lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip";
> +
>    postPatch = ''
>      # Install libnetpbm.so symlink to correct destination
>      substituteInPlace lib/Makefile \
>        --replace '/sharedlink' '/lib'
> +
> +    # TODO: move to config.mk in 10.91.4

Does not seem to be part of 10.91.4, even though the [commit](https://sourceforge.net/p/netpbm/code/3941/) is older than the [release](https://sourceforge.net/p/netpbm/code/3962/).
