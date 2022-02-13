From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Sun, 13 Feb 2022 20:21:33 +0000
Message-ID: <159859.rc805410138@nixpkgs.nixlore.dev>
In-Reply-To: <159859.rc805403586@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev> <159859.rc805403586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#discussion_r805410138
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -13,17 +13,18 @@
>  , pcre
>  , qrencode
>  , icu
> +, gspell, srtp, libnice, gnutls, gst_all_1

Following maybe required too for gstreamer plugins to be available in environment:

```
    preFixup = ''
      gappsWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH")
    '';
```
