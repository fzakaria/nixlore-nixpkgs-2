From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Wed, 02 Dec 2020 07:19:07 +0000
Message-ID: <105560.c737044595@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-737044595
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are race conditions, because both tools would like to have ultimate control over the interface name.

According to the arch wiki (https://wiki.archlinux.org/index.php/Iwd):
> Since version 1.0, iwd disables predictable renaming of wireless device. It installs the following systemd network link configuration file which prevents udev from renaming the interface to wlp#s#`

So the race condition should be gone. At first sight it does look like we don't package `iwd` properly in this regard though (at least on my system it looks the drop in config file is not present), will investigate / fix that..
