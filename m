From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Wed, 28 Apr 2021 14:38:50 +0000
Message-ID: <120526.c828510065@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-828510065
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me, but is there a way to warn that new settings might be needed for certain configurations? Should something like DeviceAllow be added to an explicit option in `services.home-assistant`?

That's somewhat disappointing. I was previously of the opinion, that I don't want to get into the rats nest of setting `DeviceAllow=`, but now I am reevaluating that. We could set to something along the lines of `DeviceAllow=/dev/ttyUSB*,/dev/ttyACM*`. Another option would be to drop `ProtectClock=` in favor of `SystemCallFilter=~@clock`, so we wouldn't set `DeviceAllow=` after all.

> I wonder if there is a way to show the actual enforced set of rules.

Use `systemctl show home-assistant.service`.
