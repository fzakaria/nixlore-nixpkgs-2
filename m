From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 02 Jan 2023 19:44:22 +0000
Message-ID: <206951.c1369168823@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1369168823
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> macOS: You can have all the addresses.
> developer: That's cool. I'd like to have that one!
> macOS: no.

There may be an implementation reason, but looking from the outside, that's incredibly weird behavior.

If macOS has some mechanism to prompt for firewall exceptions, (and it is now documented to deny that), then at least the security aspect of not binding all addresses is largely a mute point (assuming that on macOS users don't usually (or can't) disable the firewall).
While the port does not need to be "open" in the firewall, it still needs to be "free", as in "not bound to on and address by any process" (e.g. you can't have sshd running on its default port).
