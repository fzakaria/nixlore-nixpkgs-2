From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Mon, 14 Feb 2022 07:49:12 +0000
Message-ID: <159859.rc805574859@nixpkgs.nixlore.dev>
In-Reply-To: <159859.rc805403586@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev> <159859.rc805403586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#discussion_r805574859
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -13,17 +13,18 @@
>  , pcre
>  , qrencode
>  , icu
> +, gspell, srtp, libnice, gnutls, gst_all_1

I don't think gappsWrapperArgs is needed, since this derivation uses wrapGAppsHook, which sets GST_PLUGIN_SYSTEM_PATH: https://github.com/NixOS/nixpkgs/blob/9a3cfff2f9035ca0bd54ff13b608c4492eca6be3/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L34-L39
