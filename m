From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: Fix compilation failure due to mpv changes
Date: Wed, 25 Nov 2020 14:24:48 +0000
Message-ID: <104892.rc530411253@nixpkgs.nixlore.dev>
In-Reply-To: <104892.patch.7677449d51ed@nixpkgs.nixlore.dev>
References: <104892@nixpkgs.nixlore.dev> <104892.patch.7677449d51ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104892#discussion_r530411253
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpc-qt/default.nix b/pkgs/applications/video/mpc-qt/default.nix
> @@ -11,7 +11,14 @@ mkDerivation rec {
>      sha256 = "1cis8dl9pm91mpnp696zvwsfp96gkwr8jgs45anbwd7ldw78w4x5";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig qmake qttools ];
> +  patches = [
> +    (fetchurl {

Now I have seen it, wouldn't be better using fetchpatch?
