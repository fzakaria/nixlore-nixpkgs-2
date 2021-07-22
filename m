From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhythmbox: add support for more features (depend on more libraries)
Date: Thu, 22 Jul 2021 11:38:23 +0000
Message-ID: <130118.rc674718418@nixpkgs.nixlore.dev>
In-Reply-To: <130118.rc669156665@nixpkgs.nixlore.dev>
References: <130118@nixpkgs.nixlore.dev> <130118.rc669156665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130118#discussion_r674718418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
> @@ -66,11 +67,27 @@ in stdenv.mkDerivation rec {
> [...]
> +    "--enable-daap"
> +    "--enable-libnotify"
> +    "--with-libsecret"
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"

It is only done for qt apps and other none gapps or qt.
