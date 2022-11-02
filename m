From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS containers ignore macAddress settings for virtual interfaces if systemd is not used
Date: Wed, 02 Nov 2022 15:54:35 +0000
Message-ID: <198636.c1300747807@nixpkgs.nixlore.dev>
In-Reply-To: <198636@nixpkgs.nixlore.dev>
References: <198636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198636#issuecomment-1300747807
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A simple assertion would be lot better than a silent failure.

I'm not sure how to do this: an assertion like `isContainer -> macAddress != null` (and `mtu` as well) would break mirroring a real configuration in a container, which is a nice thing to have. Maybe it could be a warning that says the option has no effect.

Going the other way around, i.e. making the scripted networking backed match the networkd behavior, is trickier.
It could be done by configuring the interfaces with a one-shot service, in fact, before 822918df4cec it used to be like this, but it would cause all sort of race conditions, at least on real hardware.
