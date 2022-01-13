From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ddclient: make nsupdate protocol usuable
Date: Thu, 13 Jan 2022 19:01:30 +0000
Message-ID: <154124.c1012422133@nixpkgs.nixlore.dev>
In-Reply-To: <154124@nixpkgs.nixlore.dev>
References: <154124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154124#issuecomment-1012422133
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can everyone please stop breaking this module without testing it? This is the exact same problem as [last time](https://github.com/NixOS/nixpkgs/pull/149306).

```
Jan 13 10:51:47 shanghai 3jifr0sab601i8l2ka07c2c2cak5csg2-ddclient-prestart[948280]: install: invalid user ‘ddclient’
│ Jan 13 10:51:47 shanghai 3jifr0sab601i8l2ka07c2c2cak5csg2-ddclient-prestart[948284]: sed: can't read /run/ddclient/ddclient.conf: No such file or directory
```

It's a `DynamicUser` service, you can't just chown it like that AFAIK
