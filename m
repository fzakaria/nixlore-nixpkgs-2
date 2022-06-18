From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add opencl
Date: Sat, 18 Jun 2022 23:22:42 +0000
Message-ID: <177438.c1159581155@nixpkgs.nixlore.dev>
In-Reply-To: <177438@nixpkgs.nixlore.dev>
References: <177438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177438#issuecomment-1159581155
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15, `olive-editor` fails with:

```
Undefined symbols for architecture x86_64:
  "_avcodec_find_encoder", referenced from:
      ExportDialog::add_codec_to_combobox(QComboBox*, AVCodecID) in exportdialog.o
      ExportDialog::vcodec_changed(int) in exportdialog.o
      ExportThread::SetupVideo() in exportthread.o
      ExportThread::SetupAudio() in exportthread.o
      ProxyGenerator::transcode(ProxyInfo const&) in proxygenerator.o
      AdvancedVideoDialog::AdvancedVideoDialog(QWidget*, AVCodecID, VideoCodecParams&) in advancedvideodialog.o
  "_avcodec_flush_buffers", referenced from:
      Cacher::CacheAudioWorker() in cacher.o
      Cacher::Reset() in cacher.o
      Cacher::CacheVideoWorker() in cacher.o
  "_avcodec_receive_packet", referenced from:
      ExportThread::Encode(AVFormatContext*, AVCodecContext*, AVFrame*, AVPacket*, AVStream*) in exportthread.o
      ProxyGenerator::transcode(ProxyInfo const&) in proxygenerator.o
  "_avcodec_send_frame", referenced from:
      ExportThread::Encode(AVFormatContext*, AVCodecContext*, AVFrame*, AVPacket*, AVStream*) in exportthread.o
      ProxyGenerator::transcode(ProxyInfo const&) in proxygenerator.o
ld: symbol(s) not found for architecture x86_64
```

cc @balsoft
