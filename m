From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monkeys-audio: Fix compilation using an older version of gcc
Date: Tue, 10 May 2022 11:21:02 +0000
Message-ID: <171682.c1122259328@nixpkgs.nixlore.dev>
In-Reply-To: <171682@nixpkgs.nixlore.dev>
References: <171682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171682#issuecomment-1122259328
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what to do :tipping_hand_man:. At least now the package compiles

Yup. At least it's working.

> there's the port available at https://github.com/fernandotcl/monkeys-audio

Well, from the author's own lips: ``This port is based on Monkey's Audio Codec version 3.99 and integrates patches for [shntool](http://www.etree.org/shnutils/shntool/) compatibility. Silly licensing restrictions have hampered the development of a healthy ecosystem around this codec. Using it for anything other than decoding existing files is thus discouraged.``.

So, pretty sketchy.

Incidentally, if you want to split an ape by cue, you can just losslessly covert it to wav first using ``ffmpeg -i input.ape input.wav`` before invoking ``shnsplit -f input.cue input.wav``. Bonus points for tossing ``mktemp -d`` in there to avoid the disk thrashing.

> We should also consider packaging the latest version

[freac](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/freac) could use Monkey's Audio. But, you'll need to do as an optional nix override since hydra won't build it. Btw, freac doesn't directly includes Monkey's Audio and other similar codecs in their sources either:
https://github.com/enzo1982/freac/blob/master/tools/build-codecs#L177
https://github.com/enzo1982/freac/blob/master/tools/build-codecs#L540

All in all, none of this is a big deal really. Nixpkgs has plenty of ``unfree`` codecs for video, audio and images and many of them require local builds and/or non-catch sourcing via overrides.
