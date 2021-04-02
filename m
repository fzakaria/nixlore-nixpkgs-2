From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Fri, 02 Apr 2021 23:46:54 +0000
Message-ID: <114745.c812756944@nixpkgs.nixlore.dev>
In-Reply-To: <114745@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#issuecomment-812756944
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It tries to generate a brlapi key in /etc, which is only allowed by root it
> seems. After generating the key manually:

Thank you, I should have fixed this.

> Another issue is that the SupplementaryGroups for the brltty units contains
> pulse-access

This is a group to control access to a system wide pulseaudio server, which is
not the usual way to run pulseaudio (it's actually not recommended). In NixOS
this doesn't seem to work currently: #114399. Anyway, I don't think pulseaudio
is a requirement (and system wide even more so) and this shouldn't be an error:
this should be reported upstream.


> It seems some generic USB device identifiers are commented in the udev rules

We should probably ask about this too.
