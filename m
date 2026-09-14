From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Mon, 14 Sep 2026 15:16:51 +0000
Message-ID: <180175.c5666258738@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-5666258738
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is the right ticket to post this in but my issue at least sounds very much related: I just ran into `NetworkManager-wait-online.service` blocking my graphical session ([uwsm](https://github.com/Vladimir-csp/uwsm)/Sway) for 60s upon boot (i.e. for the duration of the timeout) because the network couldn't be configured. The issue seems to be that I set `virtualisation.docker.enable = true;` (using the default `enableOnBoot = true;`) which results in the following effective chain of dependencies:

```
uwsm
▼ waits for (via polling)
graphical.target
▼ (Requires & After)
multi-user.target
▼ (Wants & After)
docker.service
▼ (Wants & After)
network-online.target
▼ (Wants & After)
NetworkManager-wait-online.service
```

So if `NetworkManager-wait-online.service` takes long (e.g. the full 60s till it times out), `graphical.target` will, too.
