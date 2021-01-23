From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 12:07:16 +0000
Message-ID: <110582.rc563144961@nixpkgs.nixlore.dev>
In-Reply-To: <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev> <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#discussion_r563144961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -1,10 +1,43 @@
> [...]
> +  # Patching each plugin with DT_NEEDED is cumbersome and requires
> +  # hardcoding of API versions of each dependency.
> +  # Setting the rpath of the plugin shared object files does not
> +  # seem to have an effect for some plugins.
> +  # We opt for wrapping the executable with LD_LIBRARY_PATH prefix.
> +  pluginDeps = optional mp3Support lame
> +    ++ optional ffmpegSupport ffmpeg
> +    ++ optional vlcSupport vlc;

```suggestion
  pluginDeps = lib.optional mp3Support lame
    ++ lib.optional ffmpegSupport ffmpeg
    ++ lib.optional vlcSupport vlc;
```
