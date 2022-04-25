From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Mon, 25 Apr 2022 16:47:20 +0000
Message-ID: <167327.c1108806262@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#issuecomment-1108806262
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `networking.useDHCP = true` in the general case is that a device with multiple matching interfaces (e.g. a laptop with WiFi and Ethernet, which is fairly common) will never reach an "online" state if only one of the interfaces is used (which is also fairly common), even though it's perfectly usable and "online" from a user's perspective. I'd say that useDHCP should indeed default to true, but we should _also_ generate per-interface config and comment that.
