From: "DimitriPapadopoulos" <DimitriPapadopoulos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 04 Jul 2023 14:54:00 +0000
Message-ID: <231038.c1620400147@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1620400147
X-GitHub-Login: DimitriPapadopoulos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. It might be that the internal DNS servers have been taken into account, but are not reachable, because of a routing issue. Hence all DNS requests are slow, as slow as the DNS client timeout. Are pings to the IP address associated to google.com faster?
2. I suspect NetworkManager-fortivpnssl attempts to create `/etc/ppp/ip-up`, but fails. I am afraid I have no clue, except that NetworkManager-fortivpnssl is not correctly installed.
3. If I had to guess, I'd say NetworkManager-fortivpnssl needs to run as root or run a helper as root, but fails to do so. I don't know enough about NetworkManager-fortivpnssl to help much. It would probably help to run tests on a Linux distribution where NetworkManager-fortivpnssl and pppd are already properly installed, fix any issues there, and then resolve remaining issues specific to NixOS.
4. Who or what installed NetworkManager-fortivpnssl?
