From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Timeshift can't create an rsync snapshot. Always 0% progress
Date: Sun, 06 Aug 2023 16:41:37 +0000
Message-ID: <247092.c1666915710@nixpkgs.nixlore.dev>
In-Reply-To: <247092@nixpkgs.nixlore.dev>
References: <247092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247092#issuecomment-1666915710
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, when inspecting how a NixOS test for Timeshift should be like, I notice that the PATH is hard-coded to FHS ones in the `/etc/cron.d/timeshift-hourly` crontab.

```crontab
SHELL=/bin/bash
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
MAILTO=""

0 * * * * root timeshift --check --scripted
```

This apparently won't work unless the user is on a FHS distro (say Debian) with FHS-installed Timeshift.

I wonder how we should change it so it works before and after updates?
