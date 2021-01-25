From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Mon, 25 Jan 2021 11:22:26 +0000
Message-ID: <110582.rc563648876@nixpkgs.nixlore.dev>
In-Reply-To: <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev> <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#discussion_r563648876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -42,8 +62,7 @@ stdenv.mkDerivation rec {
>        --integrate-user-desktop
>      rm $out/opt/REAPER/uninstall-reaper.sh
>  
> -    wrapProgram $out/opt/REAPER/reaper \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio libjack2 ]}"
> +    ${wrapCommand}

```suggestion
  # Dynamic loading of plugin dependencies does not adhere to rpath of
  # reaper executable that gets modified with runtimeDependencies.
  # Patching each plugin with DT_NEEDED is cumbersome and requires
  # hardcoding of API versions of each dependency.
  # Setting the rpath of the plugin shared object files does not
  # seem to have an effect for some plugins.
  # We opt for wrapping the executable with LD_LIBRARY_PATH prefix.
    wrapProgram $out/opt/REAPER/reaper \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ ffmpeg lame vlc ]}"
```
