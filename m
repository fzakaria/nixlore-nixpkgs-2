From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 09 Nov 2020 03:45:20 +0000
Message-ID: <102547.c723736852@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-723736852
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulse-bridge does seem to work surprisingly well: I tried stopping the pipewire service and launching it manually with pulse-bridge enabled (I have pulseaudio disabled in my nixos config so there won't be conflicts): `pipewire-media-session -e pulse-bridge`
If steam, discord etc is launched after starting the media session, audio is working without further tweaking as expected. If they were running before this, they will likely crash or lock up when pipewire is stopped.

~~So for transparent support we'll need a nixos option to enable the pulse-bridge module as described [upstream](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/360#note_681564). Some discussion about that happened in #102514 .~~

~~The same approach could be used for the bluez5 module which is also disabled by default for now.~~
