From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: Disable insecure TKIP, enable 802.11n/ac, usability
Date: Mon, 22 Jun 2020 10:02:47 +0000
Message-ID: <91188.c647417366@nixpkgs.nixlore.dev>
In-Reply-To: <91188@nixpkgs.nixlore.dev>
References: <91188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91188#issuecomment-647417366
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realise now that there's also the question of whether hostapd will tolerate these settings if the AP hardware doesn't support them. I haven't (yet) tested this.

Yep, that is the corner case I'm most worried about here. I currently imagine it checks for the capability and dies. I'd be happy to be proven wrong though.

> If we're going to change the option structure, we should probably also consider the question of whether we should just provide a better interface, e.g. a `phy` option `[a, b, g, n, ac]` and set `hw_mode` depending on `channel`. That way we do not require the user to understand `hostapd.conf`.

Indeed, thats an important undertaking for getting real hostapd usage under way. It was already started here: https://github.com/NixOS/nixpkgs/pull/49171
