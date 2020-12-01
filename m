From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Tue, 01 Dec 2020 14:27:33 +0000
Message-ID: <105560.c736585888@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-736585888
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * WPA2 enterprise auth is broken.

In what way exactly / can you elaborate on that? I have been using `iwd` with `eduroam` quite successfully for a long time..

>     * I frequently have a weird issue where `iwd` disconnects itself for a brief moment from a wifi.

sounds more like a hardware or driver issue, but I may be mistaken; you don't have these disconnects with `wpa_supplicant` ?
and are you using `iwd` standalone, or as backend for `networkmanager` ?

**edit:** I did some digging, and it appears that `networkmanager + iwd` indeed does not support `WPA2 enterprise auth` out of the box. This is not in any way a limitation of `iwd` but of the networkmanager integration. You can simply drop a config file in `/var/lib/iwd/` as described e.g. in the [arch wiki](https://wiki.archlinux.org/index.php/Iwd#WPA_Enterprise). Also won't be a problem for the minimal image, because we don't ship `networkmanager` there anyway..
