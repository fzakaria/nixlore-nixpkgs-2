From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-gstreamer: 0.3.3 -> 0.3.4
Date: Tue, 02 Aug 2022 21:49:32 +0000
Message-ID: <184651.rc936055031@nixpkgs.nixlore.dev>
In-Reply-To: <184651.patch.cc26a157cabe@nixpkgs.nixlore.dev>
References: <184651@nixpkgs.nixlore.dev> <184651.patch.cc26a157cabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184651#discussion_r936055031
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
> @@ -8,11 +8,17 @@ symlinkJoin {
> [...]
> -      --set OBS_PLUGINS_PATH      "$out/lib/obs-plugins" \
> -      --set OBS_PLUGINS_DATA_PATH "$out/share/obs/obs-plugins"
> -  '';
> +  postBuild =
> +    let
> +      # Some plugins needs extra environment, see obs-gstreamer for an example.
> +      pluginArguments =
> +        lib.lists.foldr (item: accu: (item.passthru.obsWrapperArguments or []) ++ accu) [] plugins;

I am not sure if you really need this `foldr` here. Doesn't something like `flatten` and just simply list concatenation wouldn't work here?
