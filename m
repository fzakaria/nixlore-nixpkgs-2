From: "immindich" <immindich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Thu, 17 Feb 2022 02:40:19 +0000
Message-ID: <157061.c1042510823@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1042510823
X-GitHub-Login: immindich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add another data point here, I'm using Firefox 97 on NixOS stable and I have not been able to get video acceleration to work. It seems to work just fine for other applications like mpv, and I don't get any error messages when I run vainfo. I have intel-media-driver installed, since the older Intel driver is not compatible with my hardware.

I am using the `firefox-wayland` package on Plasma, with the following relevant config options set to true:

    media.ffmpeg.vaapi.enabled
    media.rdd-ffmpeg.enabled
    media.hardware-video-decoding.force-enabled
    media.hardware-video-decoding.enabled

However, I still get the message

    D/PlatformDecoderModule FFMPEG: VA-API FFmpeg is disabled by platform

when I run `MOZ_LOG="PlatformDecoderModule:5" firefox`.
