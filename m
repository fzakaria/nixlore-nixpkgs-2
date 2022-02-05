From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: switch to ffmpeg_5
Date: Sat, 05 Feb 2022 08:59:34 +0000
Message-ID: <156705.c1030583039@nixpkgs.nixlore.dev>
In-Reply-To: <156705@nixpkgs.nixlore.dev>
References: <156705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156705#issuecomment-1030583039
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it broke at least `mplayer`, `gst_all_1.gst-libav`, `ffmpegthumbnailer` and `openjfx15` in `staging` and `staging-next`. Failure example: https://hydra.nixos.org/build/166554514

```
../../../plugins/av/audiodecoder.c:719:15: error: implicit declaration of function 'avcodec_decode_audio4'; did you mean 'avcodec_decode_subtitle2'? [-Werror=implicit-function-declaration]
  719 |     num_dec = avcodec_decode_audio4(base->context, base->frame, &got_frame, &decoder->packet);
      |               ^~~~~~~~~~~~~~~~~~~~~
```
