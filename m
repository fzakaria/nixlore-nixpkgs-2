From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers creates Firewall on Host machine
Date: Tue, 10 Jan 2023 00:40:26 +0000
Message-ID: <209664.c1376554428@nixpkgs.nixlore.dev>
In-Reply-To: <209664@nixpkgs.nixlore.dev>
References: <209664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209664#issuecomment-1376554428
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello :wave: 
I've experienced similar behavior with another nix-based container technology (arion). In my case adding NET_ADMIN capability to the container broke all connections for any exposed ports of the container. I've debugged it down to `ip route` routes being different between cases with and without NET_ADMIN (though I haven't found what is a root cause of this behavior)

In your setup option `enableTun = true` enables NET_ADMIN capability. If access to tun device is not required for your usecase, you can try to disable tun and this probably would restore network isolation.
