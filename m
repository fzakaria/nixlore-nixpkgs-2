From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/container-config: fix useHostResolvConf default value
Date: Tue, 12 Dec 2023 00:02:44 +0000
Message-ID: <255761.c1851089314@nixpkgs.nixlore.dev>
In-Reply-To: <255761@nixpkgs.nixlore.dev>
References: <255761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255761#issuecomment-1851089314
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to [the options site](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=networking.nameservers), leaving the list empty is also done when using DHCP. Did you test with that scenario also?

yeah, with no other dns configuration and `useHostResolvConf = false;`
dns fails to work.

maybe we enable `resolvd` and set `useHostResolvConf` to false based on `stateVersion`? Each container has it's own `stateVersion` and `resolvd` is much more likely to "just work" than `useHostResolvConf`
