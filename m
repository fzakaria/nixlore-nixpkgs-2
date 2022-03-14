From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nheko: add QT_PLUGIN_PATH for embedded video/audio
Date: Mon, 14 Mar 2022 10:16:28 +0000
Message-ID: <160935.rc825786325@nixpkgs.nixlore.dev>
In-Reply-To: <160935.patch.20a0ad3d314d@nixpkgs.nixlore.dev>
References: <160935@nixpkgs.nixlore.dev> <160935.patch.20a0ad3d314d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160935#discussion_r825786325
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -79,10 +79,15 @@ mkDerivation rec {
> [...]
>  
> -  preFixup = lib.optionalString voipSupport ''
> -    # add gstreamer plugins path to the wrapper
> -    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
> -  '';
> +  preFixup = ''
> +    qtWrapperArgs+=( \
> +      --prefix QT_PLUGIN_PATH : ${lib.makeSearchPath "/lib/qt5/plugins" [ qtbase ]} \

This shouldn't be necessary: the `QT_PLUGIN_PATH` variable is already set by the `wrapQtAppsHook`.
