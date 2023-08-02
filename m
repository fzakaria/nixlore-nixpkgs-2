From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Wed, 02 Aug 2023 07:38:54 +0000
Message-ID: <243867.c1661673141@nixpkgs.nixlore.dev>
In-Reply-To: <243867@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#issuecomment-1661673141
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue on my end...

```
~/C/N/nixpkgs ✘ ./result/bin/owncast -webserverport 8080 -rtmpport 1935 -webserverip 0.0.0.0 -enableDebugFeatures
INFO[2023-08-02T09:37:30+02:00]github.com/owncast/owncast/main.go:72 main.main() Owncast v0.1.1-dev (20230802)                
INFO[2023-08-02T09:37:30+02:00]github.com/owncast/owncast/main.go:136 main.handleCommandLineFlags() Saving new web server port number to 8080    
INFO[2023-08-02T09:37:30+02:00]github.com/owncast/owncast/main.go:145 main.handleCommandLineFlags() Saving new web server listen IP address to 0.0.0.0 
INFO[2023-08-02T09:37:30+02:00]github.com/owncast/owncast/main.go:154 main.handleCommandLineFlags() Saving new RTMP server port number to 1935   
INFO[2023-08-02T09:37:30+02:00]github.com/owncast/owncast/core/transcoder/transcoder.go:124 github.com/owncast/owncast/core/transcoder.(*Transcoder).Start() FFREPORT=file="data/logs/transcoder.log":level=32 /nix/store/bwy7pjdrj637nyw1x8g9c6zr9wl85g21-ffmpeg-5.1.3-bin/bin/ffmpeg -hide_banner -loglevel warning  -fflags +genpts -flags +cgop -i  ./data/tmp/offline.ts2952639702  -map v:0 -c:v:0 libx264 -b:v:0 1008k -maxrate:v:0 1088k -g:v:0 120 -keyint_min:v:0 120 -r:v:0 24 -x264-params:v:0 "scenecut=0:open_gop=0" -bufsize:v:0 1088k -profile:v:0 high -map a:0? -c:a:0 copy -preset veryfast  -var_stream_map "v:0,a:0 " -f hls -hls_time 5 -hls_list_size 5 -hls_flags program_date_time+independent_segments -hls_playlist_type event -segment_format_options mpegts_flags=mpegts_copyts=1 -tune zerolatency -pix_fmt yuv420p -sc_threshold 0 -master_pl_name stream.m3u8 -hls_segment_filename http://127.0.0.1:37229/%v/stream-offline-%d.ts -max_muxing_queue_size 400 -method PUT http://127.0.0.1:37229/%v/stream.m3u8 
INFO[2023-08-02T09:37:30+02:00]github.com/owncast/owncast/router/router.go:439 github.com/owncast/owncast/router.Start() Web server is listening on port 8080.        
INFO[2023-08-02T09:37:30+02:00]github.com/owncast/owncast/router/router.go:441 github.com/owncast/owncast/router.Start() Configure this server by visiting /admin.    
```

It looks like `ffmpeg` is correctly found.
