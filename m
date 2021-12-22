From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A question on systemd IPAccounting=yes & IPAddressDeny=any
Date: Wed, 22 Dec 2021 15:11:55 +0000
Message-ID: <151770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151770
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi,

I was trying to jail some of my services and observed a behaviour of systemd.resource-control.

If I setup IPAccount = yes and IPAddressDeny=any without any IPAddressAllow=, the service is not able to reach any network targets over AF_INET/AF_INET6. That is the expected behaviour I guess of systemd.resource-control.

However, if I exec the following,

```
nsenter -a -t "$(systemctl show --property MainPID --value my-service)" -S some_uid -G some_gid /bin/sh
```

then, when I exec ping 8.8.8.8, I am able to reach the given target. I wonder if anybody else observed similar behaviour or rather, is this the expected behaviour or are there other service configs that I am not aware of to make network contained?

I am on nixos-unstable.

@flokli @andir @aszlig @martinetd 

thnx,
evrim.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151770
