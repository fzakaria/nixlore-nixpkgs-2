From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: ensure that we only apply touchpad options to touchpads
Date: Sun, 21 Jun 2020 02:06:26 +0000
Message-ID: <90635.c647068232@nixpkgs.nixlore.dev>
In-Reply-To: <90635@nixpkgs.nixlore.dev>
References: <90635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90635#issuecomment-647068232
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it only applies to trackpads then it wouldn't be generic enough for libinput (and wouldn't be changeable), which covers all input devices. This may have also introduced some unintended breakages since the original mapped to all input devices and it doesn't seem like Xorg just crashes from an invalid configuration from libinput.

But yeah, I think this should've just been settled through an override, which should be possible (I'm pretty sure) with a config file like `99-custom-rules.conf` in `xorg.conf.d`. Or if it isn't, then we should probably allow all the options to be `null` so that we don't set any defaults for the overrides.

For the particular issue of the custom `InputClass` not overriding, it might just be that it was overrided by the libinput configuration because it appears before it. Something like `xserver.config = mkAfter ""` might work (untested).
