From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Tue, 13 Sep 2022 12:34:28 +0000
Message-ID: <180976.c1245349146@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1245349146
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there has been a change in pulseaudio which breaks `hardware.pulseaudio.systemWide = true;`. This used to work, however as @Yarny0 has said (and provided a fix for), the `pulse-access` group appears to be [hard-coded in the pulse source](https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/blob/master/meson_options.txt#L26) (well it's a meson option but I don't think the nix expression of pulse audio allows us to change this).

If this could be merged ASAP that would be great!
