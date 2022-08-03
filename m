From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-gstreamer: 0.3.3 -> 0.3.4
Date: Wed, 03 Aug 2022 14:40:22 +0000
Message-ID: <184651.rc936750491@nixpkgs.nixlore.dev>
In-Reply-To: <184651.rc936070005@nixpkgs.nixlore.dev>
References: <184651@nixpkgs.nixlore.dev> <184651.rc936070005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184651#discussion_r936750491
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
> @@ -8,11 +8,17 @@ symlinkJoin {
> [...]
> +    let
> +      # Some plugins needs extra environment, see obs-gstreamer for an example.
> +      pluginArguments =
> +        lib.lists.concatMap (plugin: plugin.obsWrapperArguments) plugins;
> +    in ''
> +      wrapProgram $out/bin/obs \
> +        --set OBS_PLUGINS_PATH      "$out/lib/obs-plugins" \
> +        --set OBS_PLUGINS_DATA_PATH "$out/share/obs/obs-plugins" \

Took both suggestions.
