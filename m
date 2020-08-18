From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Tue, 18 Aug 2020 22:36:43 +0000
Message-ID: <93659.c675753663@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#issuecomment-675753663
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the late response, was kinda swamped.
> 
> Removing myself from reviewers, since I'm personally not very keen on an approach tied to a specific "backend", but also don't want to block this PR in any way.
> 
> Aside from that, without having tried it, I think this is a rather small addition easy enough to get in and can be useful enough to some people/setups with only moderate transition costs should something else come around.
> 
> What I think could be important here to get more feedback is an updated documentation on the usage scenarios early on, including scenarios in which this would not work well (i.e. to aid reviewers/testers gain understanding quicker). For instance, from first glance it seems to me like this would not work with services utilizing `DynamicUser`, of which we can expect more in the future based on [https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md?rgh-link-date=2020-08-18T19%3A01%3A55Z). Maybe it would be possible to add some checks to break early on for services which don't fulfill those potential expectations.
> 
> What would be also good to check is whether this could benefit from some likely upcoming related changes in systemd and how this might change the interface (see [systemd/systemd#16568](https://github.com/systemd/systemd/pull/16568)).

DynamicUser can be also supported like this: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/alertmanager.nix#L170
By using envsubst and EnvironmentFile one can work-around permission by making systemd read the secrets.
