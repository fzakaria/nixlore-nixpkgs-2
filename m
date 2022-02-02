From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Wed, 02 Feb 2022 10:57:09 +0000
Message-ID: <156121.c1027815476@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1027815476
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm as this has happened on my NixOS 21.11 install as well. I changed my hardware configuration to use another disk for boot and ultimately reverted the changes.

I couldn't reinstall/update the system due to it throwing the mentioned error
```
systemd-boot not installed in ESP.
No default/fallback boot loader installed in ESP.
could not find any previously installed systemd-boot, installing.
```

Creating the directories like @colemickens suggested actually solved it, but still a strange issue.

> ```
> sudo mkdir -p /boot/EFI/{systemd,BOOT}
> ```
