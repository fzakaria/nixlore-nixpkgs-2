From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix lxd support with ubuntu patches
Date: Wed, 28 Apr 2021 00:11:16 +0000
Message-ID: <120342.c828043665@nixpkgs.nixlore.dev>
In-Reply-To: <120342@nixpkgs.nixlore.dev>
References: <120342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120342#issuecomment-828043665
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After talking with the LXD team https://discuss.linuxcontainers.org/t/shipping-systemd-patches-for-nixos/10894 it seems like the namespace patches aren't needed so much as some custom systemd overrides.

What is the equivalent to adding this in nixOS?

systemd.extraConfig doesn't seem to be right (still getting errors). I can't use environment.etc because systemd/service is managed by the generateUnits function (and adding it there results in a build error as it's .source to a read-only path)

```
/etc/systemd/system/service.d/lxc.conf
[Service]
ProtectProc=default
ProtectControlGroups=no
ProtectKernelTunables=no
```
