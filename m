From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 21.09.20 -> 22.10.25
Date: Mon, 11 Sep 2023 04:26:37 +0000
Message-ID: <201905.rc1320980705@nixpkgs.nixlore.dev>
In-Reply-To: <201905.rc1027088797@nixpkgs.nixlore.dev>
References: <201905@nixpkgs.nixlore.dev> <201905.rc1027088797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201905#discussion_r1320980705
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -14,65 +16,59 @@
> [...]
>      sed "s_/usr/bin/nice_''${NICE}_" -i src/jobs/meltjob.cpp src/jobs/ffmpegjob.cpp
>    '';
>  
>    qtWrapperArgs = [
> -    "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
> -    "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ jack1 SDL2 ]}"
> -    "--prefix PATH : ${mlt}/bin"

Did either of you figure out the plugin issue?

I noticed that (on Arch Linux), if I use the `makepkg` (`pacman`) built binary and set `LADSPA_PATH` manually to `/nix/store/....-swh-plugins-0.4.17/lib/ladspa/` the plugins are detected just fine; however, the `nix`-built binary still doesn't (with the abovementioned `--prefix` lines).

Seems like something is weird with the nixpkgs Qt wrapper, but I don't know how to diagnose further

BTW I tested this using the latest `shotcut` version (`23.09.02`) and switching to Qt 6.
