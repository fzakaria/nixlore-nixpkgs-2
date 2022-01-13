From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ddclient: make nsupdate protocol usuable
Date: Thu, 13 Jan 2022 19:42:43 +0000
Message-ID: <154124.c1012451129@nixpkgs.nixlore.dev>
In-Reply-To: <154124@nixpkgs.nixlore.dev>
References: <154124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154124#issuecomment-1012451129
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can everyone please stop breaking this module without testing it? This is the exact same problem as [last time](https://github.com/NixOS/nixpkgs/pull/149306).

I tested this module. The reverted commit did not change the owner to ddclient as well, which is what was done here.

> 
> ```
> Jan 13 10:51:47 shanghai 3jifr0sab601i8l2ka07c2c2cak5csg2-ddclient-prestart[948280]: install: invalid user ‘ddclient’
> │ Jan 13 10:51:47 shanghai 3jifr0sab601i8l2ka07c2c2cak5csg2-ddclient-prestart[948284]: sed: can't read /run/ddclient/ddclient.conf: No such file or directory
> ```
> 
> It's a `DynamicUser` service, you can't just chown it like that AFAIK

This is true not in general. If it cannot find the user than something is wrong with your nss setup. Systemd creates this user before starting `PreStart`. Was nscd by chance restarted in the middle?
