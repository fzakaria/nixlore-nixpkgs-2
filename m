From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Sat, 15 Oct 2022 15:07:26 +0000
Message-ID: <189269.c1279763497@nixpkgs.nixlore.dev>
In-Reply-To: <189269@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#issuecomment-1279763497
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow didn't notice this.

Yes, this is a must -- services should never be run as root unless absolutely necessary.

My suggestion is to use `DynamicUser = true` and adding the `CAP_NET_BIND_SERVICE` capability (by setting `AmbientCapabilities` and `CapabilityBoundingSet`) if the port is less than 1024.
