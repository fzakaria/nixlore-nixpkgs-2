From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi: support av1 video decoding
Date: Tue, 01 Aug 2023 21:52:42 +0000
Message-ID: <246650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246650
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On other distributions ([LibreELEC](https://libreelec.tv/), [Arch Linux](https://archlinux.org/)) I can play media files with an AV1 encoded video. On NixOS (kodi-gbm) the GUI shows a frozen loading screen instead of the playing video. The audio is playing fine.

### Steps To Reproduce
1. Play an AV1 encoded video file in Kodi.

### Expected behavior
The video plays alongside the audio.

### Screenshots
(I didn't make one)

### Additional context
That happens with all AV1 encoded videos in my library.
Kodi's default skin fails to show video metadata (video codec, audio codec, aspect ratio, audio channels) on AV1 encoded videos in the video library.
VAAPI AV1 acceleration and DRM PRIME are turned off. Enabling any of those options doesn't help.

#### I already unsuccessfully tried
- Adding `dav1d` as `buildInput` to kodi. CMake reports that Dav1d is found, but the resulting kodi still cannot play AV1 videos.
- Adding `dav1d` and/or `libaom` as build inputs to kodi's ffmpeg, as well as setting `--enable-libaom` with configureFlags.
- Setting `kodi.ffmpeg` to `pkgs.ffmpeg_4-full` (as the full versions should contain AV1 decoding support).

### Notify maintainers

@aanderse @cpages @edwtjo @minijackson @peterhoeg @sephalon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.20230729.d57e8c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Kodi Log when playing AV1 videos
```
[...]
2023-08-01 23:10:57.587 T:9863     info <general>: VideoPlayer::OpenFile: REDACTED
2023-08-01 23:10:57.587 T:10005    info <general>: Creating InputStream
2023-08-01 23:10:57.613 T:10005    info <general>: Creating Demuxer
2023-08-01 23:10:57.920 T:10005    info <general>: Opening stream: 0 source: 256
2023-08-01 23:10:57.920 T:10005    info <general>: [WHITELIST] Searching the whitelist for: width: 3840, height: 1600, fps: 25.000, 3D: false
2023-08-01 23:10:57.921 T:10005    info <general>: Display resolution ADJUST : 1920x1080 @ 50.000000 Hz (21) (weight: 0.000)
2023-08-01 23:10:57.929 T:9863     info <general>: VideoPlayer: OnLostDisplay received
2023-08-01 23:10:57.929 T:9863  warning <general>: CDVDMessageQueue(audio)::Put MSGQ_NOT_INITIALIZED
2023-08-01 23:10:57.929 T:9863  warning <general>: CDVDMessageQueue(video)::Put MSGQ_NOT_INITIALIZED
2023-08-01 23:10:57.929 T:9863     info <general>: GLES: Maximum texture width: 16384
2023-08-01 23:10:57.930 T:10005    info <general>: Creating video codec with codec id: 32797
2023-08-01 23:10:57.930 T:10005    info <general>: CDVDVideoCodecFFmpeg::Open() Using codec: Alliance for Open Media AV1
2023-08-01 23:10:57.930 T:10005    info <general>: Creating video thread
2023-08-01 23:10:57.930 T:10008    info <general>: running thread: video_thread
2023-08-01 23:10:57.933 T:10005   error <general>: Unable to lookup host: 'REDACTED'
2023-08-01 23:10:57.933 T:10005    info <general>: Opening stream: 1 source: 256
2023-08-01 23:10:57.933 T:10005    info <general>: Finding audio codec for: 86076
2023-08-01 23:10:57.933 T:10005    info <general>: CDVDAudioCodecFFmpeg::Open() Successful opened audio decoder opus
2023-08-01 23:10:57.933 T:10005    info <general>: OpenStream: Allowing max Out-Of-Sync Value of 10 ms
2023-08-01 23:10:57.933 T:10005    info <general>: Creating audio thread
2023-08-01 23:10:57.933 T:10009    info <general>: running thread: CVideoPlayerAudio::Process()
2023-08-01 23:10:58.444 T:9914     info <general>: PVR Manager: Starting cleanup of cached images.
2023-08-01 23:11:00.433 T:9863     info <general>: VideoPlayer: OnResetDisplay received
2023-08-01 23:11:00.440 T:10008    info <general>: VAAPI::Close
2023-08-01 23:11:00.440 T:10008    info <general>: CDVDVideoCodecFFmpeg::Open() Using codec: Alliance for Open Media AV1
2023-08-01 23:11:00.444 T:10009    info <general>: CVideoPlayerAudio: display reset occurred, checking for passthrough
2023-08-01 23:11:00.446 T:10009    info <general>: CDVDAudioCodecFFmpeg::Open() Successful opened audio decoder opus
2023-08-01 23:11:00.446 T:10009    info <general>: Creating audio stream (codec id: 86076, channels: 2, sample rate: 48000, no pass-through)
2023-08-01 23:11:00.447 T:9879     info <general>: CActiveAESink::OpenSink - initialize sink
[...]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246650
