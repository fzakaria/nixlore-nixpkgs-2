From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-networkd: networking.defaultGateway.address is overridden by networking.defaultGateway6.address
Date: Sat, 18 Jun 2022 06:50:11 +0000
Message-ID: <178078.c1159376527@nixpkgs.nixlore.dev>
In-Reply-To: <178078@nixpkgs.nixlore.dev>
References: <178078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178078#issuecomment-1159376527
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we should be generating one route per gateway instean of one route with multiple gateways. putting the gateways into `[network]` would have the same effect, but emitting multiple routes seems clearer.
