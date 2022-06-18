From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jellyfin cannot stream data since 22.05
Date: Sat, 18 Jun 2022 09:09:03 +0000
Message-ID: <178123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178123
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Jellyfin cannot stream any videos after the update to 22.05. Transcoding worked with the configuration.

Other users may have the same issue: https://old.reddit.com/r/NixOS/comments/v2r35h/glibc_234_not_found_when_executing_ffmpeg/

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure jellyfin according to https://nixos.wiki/wiki/Jellyfin for allowing hardware transcoding
2. `firefox localhost:8086`
3. configure video source which requires transcoding

### Expected behavior
Video starts

### Screenshots
![image](https://user-images.githubusercontent.com/115218/174428724-28d5a188-c143-4182-a529-8794f5101e79.png)


### Additional context
Somehow jellyfin cannot start ffmpeg correctly the ffmpeg transcode logs ( admin -> dashboard -> logs ):
```
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg -i file:"/media/cloud/download/finished/anime/de/Texhnolyze.S01.German.DL.DTS.1080p.BluRay.x264-AST4u/Texhnolyze.Ep.01.German.DTS.5.1.DL.1080p.BluRay.x264-AST4u.mkv" -map_metadata -1 -map_chapters -1 -threads 0 -map 0:3 -map 0:0 -map -0:s -codec:v:0 libx264 -pix_fmt yuv420p -preset veryfast -crf 23 -maxrate 13033566 -bufsize 26067132 -profile:v:0 high -level 41 -x264opts:0 subme=0:me_range=4:rc_lookahead=10:me=dia:no_chroma_me:8x8dct=0:partitions=none  -force_key_frames:0 "expr:gte(t,0+n_forced*3)" -vf "scale=trunc(min(max(iw\,ih*dar)\,min(1920\,1080*dar))/2)*2:trunc(min(max(iw/dar\,ih)\,min(1920/dar\,1080))/2)*2" -start_at_zero -vsync -1 -codec:a:0 aac -ac 6 -ab 640000 -copyts -avoid_negative_ts disabled -max_muxing_queue_size 2048 -f hls -max_delay 5000000 -hls_time 3 -hls_segment_type mpegts -start_number 0 -hls_segment_filename "/var/lib/jellyfin/transcodes/486f76b6ee19e024b12b7bc60559ac62%d.ts" -hls_playlist_type vod -hls_list_size 0 -y "/var/lib/jellyfin/transcodes/486f76b6ee19e024b12b7bc60559ac62.m3u8"


/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/7gkj6zalzcn2lkizw1d3d83751i0nf2l-jellyfin-ffmpeg-4.4.1-4/lib/libavdevice.so.58)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/7gkj6zalzcn2lkizw1d3d83751i0nf2l-jellyfin-ffmpeg-4.4.1-4/lib/libavfilter.so.7)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/7gkj6zalzcn2lkizw1d3d83751i0nf2l-jellyfin-ffmpeg-4.4.1-4/lib/libavformat.so.58)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/7gkj6zalzcn2lkizw1d3d83751i0nf2l-jellyfin-ffmpeg-4.4.1-4/lib/libavcodec.so.58)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/7gkj6zalzcn2lkizw1d3d83751i0nf2l-jellyfin-ffmpeg-4.4.1-4/lib/libavutil.so.56)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/fd1p2zlqqdpr1izzysiys0xa4p16d679-libjack2-1.9.19/lib/libjack.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/vaqxlf6fk0hb43x801rdbxpf332lqdsg-openal-soft-1.22.0/lib/libopenal.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/6a6szqfm1zhql6nngrsd25x3p0hj3jhs-alsa-lib-1.2.6.1/lib/libasound.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/6dwcl7yxhnmvyxn7sh5sdqgsy6ppcfk7-libpulseaudio-15.0/lib/libpulse.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/nrf1925adxv25mxdkcpzz8146l1xdiqw-SDL2-2.0.20/lib/libSDL2-2.0.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/zwdjhavb0y3xyqqxl3cpw09s6g4ywccd-v4l-utils-1.22.1/lib/libv4l2.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/wj082sdz6m7wglwhfd9nfzqv70xigzmn-libX11-1.7.2/lib/libX11.so.6)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/4zx1vk4kk4pfsc48yir8jnmx68954989-libvmaf-2.3.1/lib/libvmaf.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/jm5yz0wkik5fihcvdl8z433kq4v0jy03-vulkan-loader-1.3.211.0/lib/libvulkan.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/1lwymdi3j7xsjvmjngpw12sxdlp2h6jx-gcc-11.3.0-lib/lib/libstdc++.so.6)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/yvlarj986n4v69dz6lhrd6h2v34alwpi-libva-2.14.0/lib/libva.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/br2yiijpaqirisdsqg76p3dxcqawhymq-zeromq-4.3.4/lib/libzmq.so.5)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/1304nkjmvhg6wrwh5xif5l4wnsizldwb-intel-media-sdk-22.3.0/lib/libmfx.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/w2qjjvhwnwhass0q540myhpy5mgxdy54-libxml2-2.9.14/lib/libxml2.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/azdfc8imas5y748j3gz0fmv07anf7sck-libbluray-1.3.1/lib/libbluray.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/1lhggmsxz73c306rzcibww54396k39j9-gnutls-3.7.3/lib/libgnutls.so.30)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/csvrv0i2rlj90xd6zw2d9xvgf3bg6lqz-srt-1.4.4/lib64/libsrt.so.1.4)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/0xj9qigmhfbvidc5ins6kqsq0bx9jr4s-libvpx-1.11.0/lib/libvpx.so.7)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/d3d2mvb3kybgbh3qn0yh5r8k46d4gizw-libwebp-1.2.1/lib/libwebp.so.7)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/x94r16s8bmrcn5pb3d3j8nva3ks8ak9p-xz-5.2.5/lib/liblzma.so.5)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/3faw288vi963hjcj8qq360hrax50wfda-dav1d-1.0.0/lib/libdav1d.so.6)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/8zjipzijxff9izh747vx1kjfcvcpfjpy-librsvg-2.54.3/lib/librsvg-2.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/nkmc0d5rchv8a4cn79c8p8vx72g7skf0-glib-2.72.2/lib/libglib-2.0.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/m51a49fx1lvj4sb7l4lg88wsh25adcwq-cairo-1.16.0/lib/libcairo.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/wgn77mykgj3pxfhc5dgxyiz3gamp4m5j-libaom-3.3.0/lib/libaom.so.3)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/v8y51ykfazakc7d63qfsyaphq9yzcb85-openjpeg-2.4.0/lib/libopenjp2.so.7)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/y07n5207pfciv0zqqbywjd0vspdwipah-svt-av1-1.0.0/lib/libSvtAv1Enc.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/46js72viwgvkz5rn4f75fhw669nda6v6-x264-unstable-2021-06-13-lib/lib/libx264.so.163)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/spvk726lzjyzgk4vjz7cifvifm5m63pg-x265-3.5/lib/libx265.so.199)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/k1jwpwkpv5hc1zpkifrrxsmd3w5l054a-xavs-55/lib/libxavs.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/by9lvwv1d55rknnvzi3id7zszvf3amq1-xvidcore-1.3.7/lib/libxvidcore.so.4)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/b7z09jvzp5n6f5cbi59ms9ylrrbxgz2z-openh264-2.2.0/lib/libopenh264.so.6)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/yvlarj986n4v69dz6lhrd6h2v34alwpi-libva-2.14.0/lib/libva-drm.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/yvlarj986n4v69dz6lhrd6h2v34alwpi-libva-2.14.0/lib/libva-x11.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/vzbckabii05cz0dpbvyh9yn9dr5ybzj6-libvdpau-1.5/lib/libvdpau.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/1q8lb04pp53c1fvdiaxy4yjl6faq8xpr-dbus-1.14.0-lib/lib/libdbus-1.so.3)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/zw84m42ma7yb03xxssvmpyyrnzg75cyr-pipewire-0.3.51-lib/lib/libpipewire-0.3.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/6dwcl7yxhnmvyxn7sh5sdqgsy6ppcfk7-libpulseaudio-15.0/lib/pulseaudio/libpulsecommon-15.0.so)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/8m2lnx80smsgkdria8c99w5qvgpgwya4-libdecor-0.1.0/lib/libdecor-0.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/zwdjhavb0y3xyqqxl3cpw09s6g4ywccd-v4l-utils-1.22.1/lib/libv4lconvert.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/1lwymdi3j7xsjvmjngpw12sxdlp2h6jx-gcc-11.3.0-lib/lib/libgomp.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/1lwymdi3j7xsjvmjngpw12sxdlp2h6jx-gcc-11.3.0-lib/lib/libubsan.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/c1h2br2ddpy7qswsjdnx6ismb0h38ibg-p11-kit-0.24.1/lib/libp11-kit.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/6jjdxcpi1c6vx6nfclbvkgs3qxll9iih-openssl-1.1.1o/lib/libcrypto.so.1.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/libsamba-util.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libtevent.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libsamba-debug-samba4.so)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/nkmc0d5rchv8a4cn79c8p8vx72g7skf0-glib-2.72.2/lib/libgio-2.0.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/f64g88aqwq3y7zjxrish51i6cb2a5fpa-libglvnd-1.4.0/lib/libEGL.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/675hhg94xrfil460prl1fq90xhvjmyms-systemd-250.4/lib/libsystemd.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/pf3yyfk2axsbb9cpa15620x2m1cql0n3-libunwind-1.6.2/lib/libunwind-x86_64.so.8)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/pf3yyfk2axsbb9cpa15620x2m1cql0n3-libunwind-1.6.2/lib/libunwind.so.8)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libmessages-dgm-samba4.so)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/acxfpcyfcd3c7n75c1f08lr3y5w1blj2-tdb-1.4.6/lib/libtdb.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libkrb5-samba4.so.26)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libldb.so.2)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/nkmc0d5rchv8a4cn79c8p8vx72g7skf0-glib-2.72.2/lib/libgmodule-2.0.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/8cba377wdphmrd2a8h5nlisns6dn8ds8-libselinux-3.3/lib/libselinux.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/f64g88aqwq3y7zjxrish51i6cb2a5fpa-libglvnd-1.4.0/lib/libGLdispatch.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/f64g88aqwq3y7zjxrish51i6cb2a5fpa-libglvnd-1.4.0/lib/libGLX.so.0)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/q8axa9jfzkbic944hf5gf90srmiwd5ra-zstd-1.5.2/lib/libzstd.so.1)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libsamba-modules-samba4.so)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libroken-samba4.so.19)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/78b2r9j25hvjmni2kla4kzn21nrh1272-samba-4.15.5/lib/samba/libhcrypto-samba4.so.5)
/nix/store/d7zafpwbh6ia3ywyh3gpp3219bm6q8l7-ffmpeg-4.4.1-bin/bin/ffmpeg: /nix/store/65hafbsx91127farbmyyv4r5ifgjdg43-glibc-2.33-117/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/f031q8z8qpxms2wz313fw7c23zklj80a-libgpg-error-1.42/lib/libgpg-error.so.0)
```

### Notify maintainers

@minijackson @jojosch @kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, stockholm/NixOS, 18.08.git.makefu-simple-vm-5860-g2e31d4bc-dirty@x/22.05pre-git (Quokka), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(makefu): `""`
 - nixpkgs: `/var/src/nixpkgs`
```
nixpkgs:
```
{
  "url": "https://github.com/NixOS/nixpkgs",
  "rev": "8b538fcb329a7bc3d153962f17c509ee49166973",
  "date": "2022-06-15T15:30:32+08:00",
  "path": "/nix/store/7r9xwvy1qc2m88cpx8sz494ad08whgqg-nixpkgs",
  "sha256": "08797zlq57i8bi8f89j38ymi8nwp5hp0vh62162k526qf6v3paqz",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178123
