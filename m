From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hosts: force adding hostname to ::1 causes issues with dnsmasq
Date: Sun, 27 Nov 2022 14:10:18 +0000
Message-ID: <202097.c1328255394@nixpkgs.nixlore.dev>
In-Reply-To: <202097@nixpkgs.nixlore.dev>
References: <202097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202097#issuecomment-1328255394
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In short - I don't want hosts to contain ::1 localhost localhost.localdomain foobar

You should be able to use something like this (not tested):
```
networking.hosts = {
  "127.0.0.1" = lib.mkForce [ ];
  "::1" = lib.mkForce [ ];
}
```

Please re-open if something like this doesn't work.

> It's doing this because of the fact that I'm using it a DNS server which uses /etc/hosts to answer to DNS requests. Not a bug, a feature : )

A bit of an "interesting" setup... :D But dnsmasq hopefully also has an option not to answer queries for addresses like `::1`.
