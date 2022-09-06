From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start up automatically when NetworkManager-wait-online is disabled
Date: Tue, 06 Sep 2022 19:41:55 +0000
Message-ID: <181237.c1238577375@nixpkgs.nixlore.dev>
In-Reply-To: <181237@nixpkgs.nixlore.dev>
References: <181237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181237#issuecomment-1238577375
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NetworkManager service doesn't start because network.target doesn't start, but it isn't clear to me how network.target is related with NetworkManager-wait-online.

I also don't understand how it is possible that networkmanager is both a dependency and depends on network.target??

```
❯ systemctl list-dependencies network.target
network.target
○ ├─network-local-commands.service
○ ├─NetworkManager-dispatcher.service
○ ├─NetworkManager.service
○ └─network-interfaces.target
❯ systemctl list-dependencies network.target --reverse
network.target
○ ├─cups.service
○ └─NetworkManager.service
```
Maybe someone more familiar NetworkManager services can help me?
