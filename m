From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhythmbox: add support for more features (depend on more libraries)
Date: Tue, 13 Jul 2021 22:40:12 +0000
Message-ID: <130118.rc669156665@nixpkgs.nixlore.dev>
In-Reply-To: <130118.patch.d6ec883de2bd@nixpkgs.nixlore.dev>
References: <130118@nixpkgs.nixlore.dev> <130118.patch.d6ec883de2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130118#discussion_r669156665
X-GitHub-Login: jtojnar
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

This should be done automatically: https://github.com/NixOS/nixpkgs/blob/a68f9c2b77662562249f7a11a9cc736d0b28f6af/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L34-L36
