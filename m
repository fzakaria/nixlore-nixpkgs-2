From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Fri, 29 May 2020 17:36:10 +0000
Message-ID: <89175.rc432637044@nixpkgs.nixlore.dev>
In-Reply-To: <89175@nixpkgs.nixlore.dev>
References: <89175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89175#discussion_r432637044
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ffmpeg_harvid.nix b/pkgs/applications/audio/ardour/ffmpeg_harvid.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A link to ffmpeg 2 under a different name, needed for Ardour format conversion";
> +    longDescription = ''
> +      Two binaries called ffmpeg_harvid and ffprobe_harvid are part of http://x42.github.io/harvid/,
> +      which Ardpour uses for it's video timeline, but also some other file format conversions.
> +      If you don't need the video timeline, this pkg will enable format conversion.

Reading http://jlhconsulting.gotdns.com/video-timeline/setup/, it seems like the reason for rename is so that the binary releases of ffmpeg from Ardour team don't overlap with the systemwide ffmpeg. This should not be an issue with nix, we could just do
```
substituteInPlace libs/ardour/video_tools_paths.cc \
  --replace 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
  --replace 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
```
