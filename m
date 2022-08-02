From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-gstreamer: 0.3.3 -> 0.3.4
Date: Tue, 02 Aug 2022 22:15:55 +0000
Message-ID: <184651.rc936070311@nixpkgs.nixlore.dev>
In-Reply-To: <184651.rc936070005@nixpkgs.nixlore.dev>
References: <184651@nixpkgs.nixlore.dev> <184651.rc936070005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184651#discussion_r936070311
X-GitHub-Login: thiagokokada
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

Also, using `concatStringsSep` means you don't need to call `toString pluginArguments`, instead you can just concat it to the other list of arguments.
