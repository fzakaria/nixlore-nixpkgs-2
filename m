From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Wed, 22 Dec 2021 20:50:20 +0000
Message-ID: <151795.c999872384@nixpkgs.nixlore.dev>
In-Reply-To: <151795@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#issuecomment-999872384
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Service `dhcpcd` does not start on one of the virtual machines:

```
-- Journal begins at Sun 2021-07-18 19:04:04 MSK, ends at Wed 2021-12-22 23:46:35 MSK. --
дек 22 23:42:33 tools systemd[1]: Starting DHCP Client...
░░ Subject: Начинается запуск юнита dhcpcd.service
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Начат процесс запуска юнита dhcpcd.service.
дек 22 23:42:33 tools dhcpcd[627]: dhcpcd-9.4.1 starting
дек 22 23:42:33 tools dhcpcd[642]: dev: loaded udev
дек 22 23:42:33 tools dhcpcd[642]: DUID 00:04:49:d7:b5:10:37:0e:41:f2:9c:36:c9:43:60:d7:90:32
дек 22 23:42:33 tools dhcpcd[642]: eth0: waiting for carrier
дек 22 23:42:33 tools dhcpcd[642]: eth0: carrier acquired
дек 22 23:42:33 tools dhcpcd[627]: ps_ctl_listen: read: Success
дек 22 23:42:33 tools dhcpcd[642]: ps_ctl_listen: read: Success
дек 22 23:44:03 tools systemd[1]: dhcpcd.service: start operation timed out. Terminating.
дек 22 23:44:03 tools dhcpcd[627]: dhcpcd_signal_cb: write: Connection refused

```
Disabling a `hardened` profile doesn't help.
