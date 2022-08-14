From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Sun, 14 Aug 2022 14:08:56 +0000
Message-ID: <186548.rc945296014@nixpkgs.nixlore.dev>
In-Reply-To: <186548.patch.593d64f975e4@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev> <186548.patch.593d64f975e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#discussion_r945296014
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
> @@ -6,19 +6,24 @@ symlinkJoin {
> [...]
> +
>        wrapCommand = [
>            "wrapProgram"
>            "$out/bin/obs"
> -          ''--set OBS_PLUGINS_PATH "$out/lib/obs-plugins"''
> -          ''--set OBS_PLUGINS_DATA_PATH "$out/share/obs/obs-plugins"''
> +          ''--set OBS_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
> +          ''--set OBS_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''

:thinking: So, I caught something which I don't consider a "blocking" issue. But, we may hit some conflicts here since the derivation, produced in `pluginsJoined`, have more than the needed directories. For example, with `obs-vkcatpure` it ends adding the `bin/obs-*capture` files to the derivation.

What do you think about having `pluginsJoined` and `pluginsDataJoined`, mapping the list to append `/lib/obs-plugins` or `/share/obs/obs-plugins` to the paths?
