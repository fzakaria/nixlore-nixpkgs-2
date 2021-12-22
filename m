From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2 service: don't use dynamic user
Date: Wed, 22 Dec 2021 11:34:46 +0000
Message-ID: <151613.c999508694@nixpkgs.nixlore.dev>
In-Reply-To: <151613@nixpkgs.nixlore.dev>
References: <151613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151613#issuecomment-999508694
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure exactly how to reproduce -- this has started after several days of working under load, and went unnoticed for quite some time. My current understanding is that it happens when some kind of transaction log files are rotated.

FWIW before unsetting `DynamicUser` I spent some time inside `strace` trying to understand what's the root cause. It seems `influxdb` is in a wrong working directory when it tries to remove the file. The issue was perfectly reproducible (reboots, full copy of `/var/lib/private/influxdb2` and other attempts didn't solve it) until I started moving `.service` file closer to stock Debian version line by line.
