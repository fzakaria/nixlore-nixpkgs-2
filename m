From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: start new peers when they are added
Date: Fri, 04 Nov 2022 14:09:57 +0000
Message-ID: <199416.c1303613952@nixpkgs.nixlore.dev>
In-Reply-To: <199416@nixpkgs.nixlore.dev>
References: <199416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199416#issuecomment-1303613952
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried reloadTriggers instead of restartTriggers but systemd refuses to reload this type of units.
> 
> You mean it wouldn't reload the dependent units?

```
reloading the following units: wireguard-wg0.service
Failed to reload wireguard-wg0.service: Job type reload is not applicable for unit wireguard-wg0.service.
```
> 
> > If you have better suggestions I'm all ears :)
> 
> What about something like this: we create an intermediate target that, upon restart, will restart all the peer units, but is only a soft dependency (`After=`) on the main service?
> 
> That definitely has flaws but like... maybe someone can work it into something better ;)

let me try
