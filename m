From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Wed, 09 Mar 2022 16:17:21 +0000
Message-ID: <163066.c1063100914@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1063100914
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's an interesting question. I didn't explicitly enable Pipewire anythere, my sound config is just:
> 
> ```
> sound.enable = true;
> hardware.pulseaudio.enable = true;
> ```
> 
> Basically, I have no idea of audio systems on Linux and I just assumed that it was some sort of backend for PulseAudio. On my system however, the Pipewire and Wireplumber services are there. Maybe that's some sort of bug in the NixOS audio submodules?

Pipewire and Pulseaudio are (should be) mutually exclusive. They both try to multiplex the underlying hardware, so if you're running both of them, that may or may not work depending on whether the physical sound hardware is capable of handling multiple streams. Some is, some isn't. It's not as common to have that functionality as it used to be, since modern CPUs are more than capable of handling it in software.

How it _should_ work is that:

- If sound.enable is set, that brings up the default audio manager. Whatever that is. Pipewire would be a good choice.
- If hardware.pulseaudio.enable is also set, that enables pulseaudio _and disables pipewire_.
- If both pulseaudio and pipewire are explicitly enabled, that should hit an assert. There are very few cases in which enabling both makes any sense. Pipewire has a pulseaudio compat layer; this is not the same thing as running pulseaudio itself.

But I haven't checked the actual behaviour of nixos, so I have no idea what's happening. Try `systemctl status | egrep 'pipewire|pulseaudio'`; this should tell us what is running on your system.
