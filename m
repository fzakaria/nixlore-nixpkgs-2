From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Mon, 28 Jun 2021 17:54:55 +0000
Message-ID: <126285.c869894720@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-869894720
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the patch from https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-857309193 on master (2db14a9cb5a9477b80db549b302b15cbebc77b3d, tdesktop 2.8.1).
The original error message is gone, but it still crashed with different error messages when joining a chat room or starting a personal phone call.
Note that I didn't have a microphone on my PC, but I'm able to listen-only before.

Tested with pulseaudio-only and pipewire-only but with no luck.

Start a personal phone call:
```
D/tgvoip: === Updating voip config ===
D/tgvoip: {"enable_vp8_encoder":true,"enable_vp8_decoder":true,"enable_vp9_encoder":true,"enable_vp9_decoder":true,"enable_h265_encoder":true,"enable_h265_decoder":true,"enable_h264_encoder":true,"enable_h264_decoder":true,"audio_frame_size":60,"jitter_min_delay_60":2,"jitter_max_delay_60":10,"jitter_max_slots_60":20,"jitter_losses_to_reset":20,"jitter_resync_threshold":0.5,"audio_congestion_window":1024,"audio_max_bitrate":20000,"audio_max_bitrate_edge":16000,"audio_max_bitrate_gprs":8000,"audio_max_bitrate_saving":8000,"audio_init_bitrate":16000,"audio_init_bitrate_edge":8000,"audio_init_bitrate_gprs":8000,"audio_init_bitrate_saving":8000,"audio_bitrate_step_incr":1000,"audio_bitrate_step_decr":1000,"use_system_ns":true,"use_system_aec":true,"force_tcp":false,"jitter_initial_delay_60":2,"adsp_good_impls":"(Qualcomm Fluence)","bad_call_rating":true,"use_ios_vpio_agc":false,"use_tcp":false,"audio_medium_fec_bitrate":20000,"audio_medium_fec_multiplier":0.1,"audio_strong_fec_bitrate":7000}
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
Invalid return value 0 for stream protocol
zsh: illegal hardware instruction (core dumped)  telegram-desktop
```

Entering a group chat:
```
(basic_port_allocator.cc:1474): AllocationSequence: No STUN server configured, skipping.
(adm_helpers.cc:77): Failed to set stereo recording mode.
(webrtc_voice_engine.cc:387): WebRtcVoiceEngine::ApplyOptions: AudioOptions {aec: 1, agc: 1, ns: 1, hf: 1, swap: 0, audio_jitter_buffer_max_packets: 200, audio_jitter_buffer_fast_accelerate: 0, audio_jitter_buffer_min_delay_ms: 0, audio_jitter_buffer_enable_rtx_handling: 0, typing: 1, experimental_agc: 0, experimental_ns: 0, residual_echo_detector: 1, }
(webrtc_voice_engine.cc:496): Stereo swapping enabled? 0
(webrtc_voice_engine.cc:501): NetEq capacity is 200
(webrtc_voice_engine.cc:507): NetEq fast mode? 0
(webrtc_voice_engine.cc:513): NetEq minimum delay is 0
(webrtc_voice_engine.cc:519): NetEq handle reordered packets? 0
(webrtc_voice_engine.cc:539): Experimental ns is enabled? 0
(webrtc_voice_engine.cc:590): NS set to 1
(webrtc_voice_engine.cc:594): Typing detection is enabled? 1
(audio_processing_impl.cc:658): Highpass filter activated: 0
zsh: illegal hardware instruction (core dumped)  telegram-desktop
```
