From: "Noir-" <Noir-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jellyfin fails to transcode due to dependency error in libpng16
Date: Tue, 25 Aug 2020 23:31:28 +0000
Message-ID: <96321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96321
X-GitHub-Login: Noir-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If Jellyfin tries to transcode certain media using ffmpeg it fails because of a faulty dependency regarding libm and glibc. This prevents any playback.

**To Reproduce**
I'm not sure which kind of media triggers this bug. This is the ffmpeg log of a failed transcode:
```
http://192.168.1.42:8096/videos/5f1a6520-1220-d964-aecd-1d340730121e/live.m3u8?DeviceId=TW96aWxsYS81LjAgKFgxMTsgTGludXggeDg2XzY0KSBBcHBsZVdlYktpdC81MzcuMzYgKEtIVE1MLCBsaWtlIEdlY2tvKSBDaHJvbWUvODQuMC40MTQ3LjEzNSBTYWZhcmkvNTM3LjM2fDE1OTgyMDM0NDE3MDY1&MediaSourceId=5f1a65201220d964aecd1d340730121e&VideoCodec=h264&AudioCodec=mp3,aac&VideoBitrate=139808000&AudioBitrate=192000&PlaySessionId=386e61bb77c447d28907bd4cfa5cf0fc&api_key=38aaaa3932da4be9b947649733354a03&TranscodingMaxAudioChannels=2&RequireAvc=false&Tag=da2262828ba2fca89243bce1d4dc57d5&SegmentContainer=ts&MinSegments=1&BreakOnNonKeyFrames=True&h264-profile=high,main,baseline,constrainedbaseline,high10&h264-level=51&TranscodeReasons=ContainerNotSupported

{"Protocol":"File","Id":"5f1a65201220d964aecd1d340730121e","Path":"/media/something.avi","Type":"Default","Container":"avi","Name":"something","IsRemote":false,"ETag":"da2262828ba2fca89243bce1d4dc57d5","ReadAtNativeFramerate":false,"IgnoreDts":false,"IgnoreIndex":false,"GenPtsInput":false,"SupportsTranscoding":true,"SupportsDirectStream":true,"SupportsDirectPlay":true,"IsInfiniteStream":false,"RequiresOpening":false,"RequiresClosing":false,"RequiresLooping":false,"SupportsProbing":true,"VideoType":"VideoFile","MediaStreams":[],"Formats":[],"RequiredHttpHeaders":{}}

/nix/store/nc7ic78k0zl3b9ar9kcin9pw93lfhwaw-ffmpeg-3.4.7-bin/bin/ffmpeg -f avi -i file:"/media/something.avi" -map_metadata -1 -map_chapters -1 -threads 0 -sn -codec:v:0 libx264 -pix_fmt yuv420p -preset veryfast -crf 19 -maxrate 139808000 -bufsize 279616000 -profile:v high -level 4.1 -x264opts:0 subme=0:me_range=4:rc_lookahead=10:me=dia:no_chroma_me:8x8dct=0:partitions=none -force_key_frames "expr:gte(t,n_forced*3)" -flags -global_header -vsync -1 -codec:a:0 libmp3lame -ac 2 -ab 192000  -f segment -max_delay 5000000 -avoid_negative_ts disabled -start_at_zero -segment_time 3  -individual_header_trailer 0 -segment_format mpegts -segment_list_entry_prefix "hls/c1c5b3e91a211859fccad37ae134c7d2/" -segment_list_type m3u8 -segment_start_number 0 -segment_list "/var/lib/jellyfin/transcoding-temp/c1c5b3e91a211859fccad37ae134c7d2.m3u8" -y "/var/lib/jellyfin/transcoding-temp/c1c5b3e91a211859fccad37ae134c7d2%d.ts"


/nix/store/nc7ic78k0zl3b9ar9kcin9pw93lfhwaw-ffmpeg-3.4.7-bin/bin/ffmpeg: /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/i3h1q2qpawskwiq4slr6fcs682qilnx6-libpng-apng-1.6.37/lib/libpng16.so.16)
```


**Additional context**
Since Jellyfin 10.6.3 is not in the nixos-unstable channel yet, I manually patched the derivation to make it build.

**Notify maintainers**
@nyanloutre @minijackson 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.60, NixOS, 20.03.2839.0c59c1296b2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-unstable-20.09pre239318.c59ea8b8a0e, nixos-20.03.2839.0c59c1296b2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96321
