From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: peer endpoints are set after the opportunities to set DNS configuration
Date: Mon, 18 Apr 2022 11:26:09 +0000
Message-ID: <169128.c1101328173@nixpkgs.nixlore.dev>
In-Reply-To: <169128@nixpkgs.nixlore.dev>
References: <169128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169128#issuecomment-1101328173
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry for not making it clearer. `192.168.2.1` _is_ `wg.example.com`'s IP within the wireguard subnet. So in order to resolve `wg.example.com` with `192.168.2.1` the connection with the peer at `wg.example.com` must already have been established. To break this chicken-and-egg looking-problem, `wg.example.com` is also resolvable globally through DNS servers like those provided by Google, Cloudflare or Quad9, which allows resolving the peer's address when setting up the tunnel for the first time.

Note that this sort of setup does work correctly with `wg-quick` as it sets up (⇒ resolves the address of) the peer first before [adding the routes and the DNS configuration](https://github.com/WireGuard/wireguard-tools/blob/1fd95708391088742c139010cc6b821add941dec/src/wg-quick/linux.bash#L331-L340).
