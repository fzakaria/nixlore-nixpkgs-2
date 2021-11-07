From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Sun, 07 Nov 2021 21:26:15 +0000
Message-ID: <144590.c962683334@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-962683334
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of
If the route type is the default "unicast", then `ip route` (and therefore the default scripted network backend) and networkd set the route scope differently. `ip route` sets it to `link` while networkd sets it to `global`. If you want consistency between the two implementations, set the route scope manually with `networking.interfaces.eth0.ipv4.routes = [{ options.scope = "link"; }]` for example.
