From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: missing systemd unit tmp.mount
Date: Sat, 13 Jun 2020 10:39:44 +0000
Message-ID: <90188.c643605149@nixpkgs.nixlore.dev>
In-Reply-To: <90188@nixpkgs.nixlore.dev>
References: <90188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90188#issuecomment-643605149
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the upstream `basic.target` already includes a `Wants=tmp.mount`:

https://github.com/systemd/systemd/blob/master/units/basic.target#L22

The line below explicitly says "this should not be considered an error", so it seems `tmp.mount` could be a missing unit on other distros as well, and should be ignored - meaning it's not a nixpkgs issue.

Let's carry the more general discussion over to https://github.com/NixOS/nixpkgs/issues/88597#issuecomment-643605108.
