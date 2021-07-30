From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: fix config reload
Date: Fri, 30 Jul 2021 01:21:31 +0000
Message-ID: <131885.c889560840@nixpkgs.nixlore.dev>
In-Reply-To: <131885@nixpkgs.nixlore.dev>
References: <131885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131885#issuecomment-889560840
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, good point. It should only be used with services that are highly stateful. From a quick grep these are primarily:

- firewall (shorewall, ferm, nftables, iptables)
- irc daemons (solanum)
- routing daemons (bird)
- dbus
- apparmor
- gitlab-runner (may otherwise interrupt running ci jobs?)

All things considered, there is no such statefulness in a DHCP server, so I'll walk back on that option.
