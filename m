From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split dns with systemd-resolved + tailscale stop working after a deploy
Date: Mon, 25 Apr 2022 20:59:40 +0000
Message-ID: <104414.c1109034845@nixpkgs.nixlore.dev>
In-Reply-To: <104414@nixpkgs.nixlore.dev>
References: <104414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104414#issuecomment-1109034845
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was likely fixed in either 1.22 or 1.24: we used to not detect systemd-resolved restarting (which clears all its DNS config), but some months ago we added the logic to monitor dbus and reprogram resolved after a restart. Anecdotally, my NixOS desktops and servers don't have any Tailscale DNS issues across deploys at this point.

That fix also addressed a more subtle race condition during bootup, where tailscaled could sometimes start up prior to resolved being registered on the system bus. When that happened, tailscaled would switch to direct /etc/resolv.conf management, which broke a bunch of things. The change to monitor the bus for resolved also fixed that, by having tailscaled figure out that resolved _should_ be in charge, and waiting for it to appear on the system bus.

IOW, unless this is still reproducible, I think this can be closed as fixed.
