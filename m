From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Thu, 12 Nov 2020 19:28:39 +0000
Message-ID: <98176.c726290509@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-726290509
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've had some time to try and reproduce the error. Here is the script I have to try to get in your situation:

Script
```bash
#!/bin/sh
systemd-run \
	--pty \
	\
	-p BindReadOnlyPaths=/home/minijackson/Videos \
	-p ProtectHome=tmpfs \
	\
	-p NoNewPrivileges=true \
	-p DeviceAllow="char-drm rw" \
	-p AmbientCapabilities= \
	-p CapabilityBoundingSet= \
	-p LockPersonality=true \
	\
	-p PrivateTmp=true \
	-p PrivateUsers=true \
	\
	-p ProtectClock=true \
	-p ProtectControlGroups=true \
	-p ProtectHostname=true \
	-p ProtectKernelLogs=true \
	-p ProtectKernelModules=true \
	-p ProtectKernelTunables=true \
	\
	-p RemoveIPC=true \
	\
	-p RestrictNamespaces=true \
	-p RestrictAddressFamilies="AF_NETLINK AF_INET AF_INET6" \
	-p RestrictRealtime=true \
	-p RestrictSUIDSGID=true \
	\
	-p SystemCallArchitectures=native \
	-p SystemCallErrorNumber=EPERM \
	-p SystemCallFilter="@system-service" \
	-p SystemCallFilter="~@chown" \
	-p SystemCallFilter="~@cpu-emulation" \
	-p SystemCallFilter="~@debug" \
	-p SystemCallFilter="~@keyring" \
	-p SystemCallFilter="~@memlock" \
	-p SystemCallFilter="~@module" \
	-p SystemCallFilter="~@obsolete" \
	-p SystemCallFilter="~@privileged" \
	-p SystemCallFilter="~@setuid" \
	ffmpeg \
		-hwaccel vaapi -hwaccel_output_format vaapi -vaapi_device /dev/dri/renderD128 \
		-i file:/home/minijackson/Videos/$RANDOM_VIDEO_FILE_I_HAVE_ON_MY_COMPUTER.mkv \
		-map_metadata -1 -map_chapters -1 \
		-threads 0 -map 0:0 -map 0:1 -codec:v:0 h264_vaapi \
		-b:v 639378 -maxrate 639378 -bufsize 1278756 -profile:v high -level 41  -force_key_frames:0 "expr:gte(t,0+n_forced*3)" -g 72 -keyint_min 72 -sc_threshold 0 \
		-vf "format=nv12|vaapi,hwupload,scale_vaapi=w=638:h=266:format=nv12" \
		-start_at_zero -vsync -1 -codec:a:0 libmp3lame -ac 2 -ab 160622  -copyts -avoid_negative_ts disabled -f hls -max_delay 5000000 -hls_time 3 -individual_header_trailer 0 -hls_segment_type mpegts -start_number 0 -hls_playlist_type vod -hls_list_size 0 -y \
		/tmp/thing.m3u8

```
Some things to note:

- I see that you have added `ProtectDevices=true` in your unit file, but the option is actually called `PrivateDevices` :wink: and it actually makes a new `/dev` mount without the drm device, so it cannot work with this option. That's another thing to fix already!
- `SystemCallFilter` doesn't seem to be parsed by systemd when specified on the same line, that's weird because it works fine thi `RestrictAddressFamilies`
- It actually works on my machine! I have tried it also with `DynamicUser=true` just in case specifying a different user would change something, and it also worked :-/

@xwvvvvwx Can you tell me if this script is also working for you?

I have missed it in my previous message, but it seems your last error comes from a missing symbol, can you check if you have access to the libraries from inside the unit, and if they do contain the symbol ffmpeg is looking for?
