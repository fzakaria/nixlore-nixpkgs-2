From: "tournemire" <tournemire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Mon, 14 Feb 2022 18:09:03 +0000
Message-ID: <159859.rc806112112@nixpkgs.nixlore.dev>
In-Reply-To: <159859.rc805403586@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev> <159859.rc805403586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#discussion_r806112112
X-GitHub-Login: tournemire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -13,17 +13,18 @@
>  , pcre
>  , qrencode
>  , icu
> +, gspell, srtp, libnice, gnutls, gst_all_1

> This may not be right, but as I was working on upgrade myself, and noticed that other derivations refer to gstreamer, et. al. directly, e.g. in `top-level-packages.nix`:
> 
> ```
>     monado = callPackage ../applications/graphics/monado {
>     ▏ inherit (gst_all_1) gstreamer gst-plugins-base;
>     };
> ```

I don't quite understand the implications of this, besides inputting only the required parts of gst_all_1 to the package, but following consensus seems pretty safe.
