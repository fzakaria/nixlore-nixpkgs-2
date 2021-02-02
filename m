From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Tue, 02 Feb 2021 19:11:02 +0000
Message-ID: <110615.c771901854@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-771901854
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this @jansol. I tried out this build because I got a new pair of headphones that uses AAC (now available in 0.3.19), and the audio works great! Although, I'm having problems configuring things through pavucontrol:
```
Feb 02 14:03:57 atlantis pipewire-pulse[2105]: pulse-server 0x9f0bd0: [PulseAudio Volume Control] ERROR command:96 (SET_SINK_PORT) tag:35 error:1 (Permission denied)
Feb 02 14:03:57 atlantis pipewire-pulse[2105]: pulse-server 0x9f0bd0: [PulseAudio Volume Control] ERROR command:97 (SET_SOURCE_PORT) tag:36 error:1 (Permission denied)
Feb 02 14:03:57 atlantis pipewire-pulse[2105]: pulse-server 0x9f0bd0: [PulseAudio Volume Control] ERROR command:96 (SET_SINK_PORT) tag:37 error:1 (Permission denied)
Feb 02 14:04:03 atlantis pipewire-pulse[2105]: pulse-server 0x9f0bd0: [PulseAudio Volume Control] ERROR command:36 (SET_SINK_VOLUME) tag:38 error:1 (Permission denied)
```

From what I understand, those commands should only be writing to the socket in `$XDG_RUNTIME_DIR/pulse`, so I'm not sure why it's failing now. It also fails in 0.3.19.
