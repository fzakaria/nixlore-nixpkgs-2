From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix drmSupport flag
Date: Mon, 28 Mar 2022 15:58:41 +0000
Message-ID: <166078.rc836592215@nixpkgs.nixlore.dev>
In-Reply-To: <166078.patch.2a3247480291@nixpkgs.nixlore.dev>
References: <166078@nixpkgs.nixlore.dev> <166078.patch.2a3247480291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166078#discussion_r836592215
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -98,10 +98,16 @@
>  , googleAPISupport ? geolocationSupport
>  , webrtcSupport ? !privacySupport
>  
> +# digital rights managemewnt
> +
> +# This flag controls whether Firefox will show the nagbar, that allows
> +# users at runtime the choice to enable Widevine CDM support when a site
> +# requests it

```suggestion
# users at runtime the choice to enable Widevine CDM support when a site
# requests it, you can disable the nagbar by setting:
# `media.gmp-widevinecdm.visible = false` in about:config
```
