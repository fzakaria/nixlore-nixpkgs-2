From: "mackdroid" <mackdroid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 23 Nov 2021 19:31:09 +0000
Message-ID: <102547.c977063744@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-977063744
X-GitHub-Login: mackdroid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jansol thanks for the help. I've been trying to convert this pulseaudio script to pipewire:
> 
> ```
> load-module module-udev-detect tsched=0
> .include /etc/pulse/default.pa
> set-card-profile alsa_card.pci-0000_07_00.4 output:analog-surround-51+input:analog-stereo
> load-module module-remap-sink sink_name=headphones sink_properties="device.description='Headphones'" remix=no master=alsa_output.pci-0000_07_00.4.analog-surround-51 channels=2 master_channel_map=front-left,front-right channel_map=front-left,front-right
> load-module module-remap-sink sink_name=speakers sink_properties="device.description='Speakers'" remix=no master=alsa_output.pci-0000_07_00.4.analog-surround-51 channels=2 master_channel_map=rear-left,rear-right channel_map=front-left,front-right
> load-module module-virtual-surround-sink sink_name=vsurround channels=6 hrir=/home/daniel/.hrir/eq.wav sink_properties=device.description=VirtualSurround sink_master=headphones
> set-default-sink vsurround
> ```

pacmd in `pulseaudioLight` package
