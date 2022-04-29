From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.37.116 -> 1.38.109 and fix VAAPI/Vulkan
Date: Fri, 29 Apr 2022 16:03:10 +0000
Message-ID: <170655.rc861943830@nixpkgs.nixlore.dev>
In-Reply-To: <170655.rc861893648@nixpkgs.nixlore.dev>
References: <170655@nixpkgs.nixlore.dev> <170655.rc861893648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170655#discussion_r861943830
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -41,63 +40,61 @@
> [...]
> -  xdg-utils
> -  xorg.libxcb
> -  zlib
> -];
> +let
> +  opusWithCustomModes = libopus.override {
> +    withCustomModes = true;
> +  };

I have also followed what is done in `google-chrome` and `chromium`, so I assumed it would be okay. But even so, I don't really understand from your comment how I should change this part, sorry ~~"
