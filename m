From: "henrikolsson" <henrikolsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-suppression-for-voice: init at 2020-10-12
Date: Sat, 17 Oct 2020 15:54:28 +0000
Message-ID: <100688.c711034070@nixpkgs.nixlore.dev>
In-Reply-To: <100688@nixpkgs.nixlore.dev>
References: <100688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100688#issuecomment-711034070
X-GitHub-Login: henrikolsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did/does this actually work for you? I remember packaging this a while back and trying to use it with pulseaudio, because I was really impressed with RNNoise in mumble, but couldn't get it to work.

Yes, it works for me. Using it as suggested in the readme with pulseaudio loopback and monitor. My ~/.config/pulse/default.pa:

    .include /etc/pulse/default.pa
    
    load-module module-null-sink sink_name=mic_denoised_out rate=48000
    load-module module-ladspa-sink sink_name=mic_raw_in sink_master=mic_denoised_out label=noise_suppressor_mono plugin=/home/henrik/src/nix/noise-suppression-for-voice/result/lib/ladspa/librnnoise_ladspa.so control=50
    load-module module-loopback source=alsa_input.usb-ZOOM_Corporation_H1n_000000000000-00.analog-stereo sink=mic_raw_in channels=1 source_dont_move=true sink_dont_move=true latency_msec=1
    
    set-default-source mic_denoised_out.monitor


In what way didn't it work for you?
