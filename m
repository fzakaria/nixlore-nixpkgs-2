From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 21.09.20 -> 22.10.25
Date: Tue, 22 Nov 2022 09:46:11 +0000
Message-ID: <201905.rc1029099834@nixpkgs.nixlore.dev>
In-Reply-To: <201905.rc1027088797@nixpkgs.nixlore.dev>
References: <201905@nixpkgs.nixlore.dev> <201905.rc1027088797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201905#discussion_r1029099834
X-GitHub-Login: woffs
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

 - open a video or project
 - select a clip or section
 - if necessary activate View -> Filters
 - in the Filters tab
 - click +
 - click Audio
 - there should be ~23 audio filters to choose from. without LADSPA and FREI0R there are much less filters offered
 
Hope this helps; I remember it was not easy to get shotcut in NixOS recognize these additional filter libs.
