From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Sat, 07 Nov 2020 11:33:52 +0000
Message-ID: <98176.c723434523@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-723434523
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit broke playback on my iOS devices. With these options enabled, I always see lines similar to the following in the log when attempting playback from my iPad:

```
Nov 07 12:14:24 media jellyfin[862]: [12:14:24] [INF] [152] App: /nix/store/2fsbva8301l68byx2p5rllp4xcrdmnhq-ffmpeg-4.3.1-bin/bin/ffmpeg -fflags +genpts -hwaccel vaapi -hwaccel_output_format vaapi -vaapi_device /dev/dri/renderD128 -i file:"/media/tv/some_file.mkv" -map_metadata -1 -map_chapters -1 -threads 0 -map 0:0 -map 0:1 -map -0:s -codec:v:0 copy -bsf:v h264_mp4toannexb -vsync -1 -codec:a:0 ac3 -ac 2 -ab 384000 -af "volume=2" -copyts -avoid_negative_ts disabled -f hls -max_delay 5000000 -hls_time 6 -individual_header_trailer 0 -hls_segment_type mpegts -start_number 0 -hls_segment_filename "/var/lib/jellyfin/transcodes/8c910c174baf33b1da1d60100c3f6595%d.ts" -hls_playlist_type vod -hls_list_size 0 -y "/var/lib/jellyfin/transcodes/8c910c174baf33b1da1d60100c3f6595.m3u8"
Nov 07 12:14:24 media jellyfin[862]: [12:14:24] [ERR] [152] App: FFMpeg exited with code 1
Nov 07 12:14:24 media jellyfin[862]: [12:14:24] [WRN] [145] App: cannot serve /var/lib/jellyfin/transcodes/8c910c174baf33b1da1d60100c3f65950.ts as transcoding quit before we got there
```

after reverting this commit ffmpeg no longer crashes and playback succeeds.
