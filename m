From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 27 Dec 2020 18:26:35 +0000
Message-ID: <102547.c751500782@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-751500782
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  @ilya-fedin can you edit the alsa bits in the OP since you seem to be familiar with it?

Looks like I have not enough rights :(

I know at least two problems with alsamixer (seems to be bugs in the pipewire's shim):
* Volume changes don't reflect with volume on PA/PW/Jack APIs, unlike with pulseaudio's alsa shim
* If set volume to 0% with alsamixer, it is impossible to revert the volume to normal with it, but amixer works:
    1. Find id of the volume control with `amixer controls` (it is `numid=3,iface=MIXER,name='Master Playback Volume'` for me)
    2. Reset the volume: `amixer cset numid=3 100%` (where `numid=3` is your numid)
