From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config produces network configuration that times out when interface is removed
Date: Tue, 29 Dec 2020 23:05:25 +0000
Message-ID: <107908.c752270688@nixpkgs.nixlore.dev>
In-Reply-To: <107908@nixpkgs.nixlore.dev>
References: <107908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107908#issuecomment-752270688
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the systemd-networkd-based solution, I'd suggest adding `dhcpV4Config.RouteMetric = 1025;` for `wl*` so that ethernet is preferred if available.

Related: #10001 #75515
