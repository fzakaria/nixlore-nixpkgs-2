From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: allow udev-trigger to run on lxd containers with nesting
Date: Wed, 27 Sep 2023 13:48:02 +0000
Message-ID: <255116.c1737438575@nixpkgs.nixlore.dev>
In-Reply-To: <255116@nixpkgs.nixlore.dev>
References: <255116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255116#issuecomment-1737438575
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add some more description here. The problem this PR solves is that networkd fails to even locate the .network files without this service. Without this change, networkd throws these warnings:

```
Sep 27 09:44:41 test1 systemd-networkd[4365]: Failed to increase receive buffer size for general netlink socket, ignoring: Operation not permitted
Sep 27 09:44:41 test1 systemd-networkd[4365]: Failed to increase buffer size for device monitor, ignoring: Operation not permitted
```

and is unable to locate the configuration

```
[root@test1:~]# networkctl status eth0
● 34: eth0                                                             
                     Link File: n/a
                  Network File: n/a
                         State: routable (pending)
                  Online state: unknown
```

Even though the files are there (either default dhcp, or manually configured)

```
[root@test1:~]# cat /etc/systemd/network/99-ethernet-default-dhcp.network 
[Match]
Name=en*
Name=eth*
```

And results in a system that does not configure the network fully.
