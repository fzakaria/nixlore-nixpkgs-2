From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `wait-online` options
Date: Tue, 29 Mar 2022 17:51:31 +0000
Message-ID: <166142.c1082196710@nixpkgs.nixlore.dev>
In-Reply-To: <166142@nixpkgs.nixlore.dev>
References: <166142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166142#issuecomment-1082196710
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for explicitly specifying a list of interfaces, I personally mark interfaces managed otherwise, or not managed at all as unmanaged for networkd, instead of setting that, but I can understand people just might want to explicitly hardcode a list.

It seems like making a device `Unmanaged` is not enough to make `systemd-networkd-wait-online` ignore it. In my case, `networkctl` reports

```
12 wg42     wireguard routable    unmanaged
```

and `wait-online` succeeds even if my other interfaces are `no-carrier`, unless I add `wg42` to `ignoredInterfaces`.
