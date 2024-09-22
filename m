From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 22 Sep 2024 13:36:49 +0000
Message-ID: <238386.c2366791685@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2366791685
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand it right, it attempts to mount the TZDIR directory below /usr/share/zoneinfo
> But with TZDIR set, applications will try to look under TZDIR under the value of TZDIR not under /usr/share/zoneinfo

I think that is right. Flatpak should add` TZDIR` to blacklist (i.e. [this](https://github.com/NixOS/nixpkgs/pull/343704)) upstream, now that `TZDIR` from the host is properly mounted to `/usr/share/zoneinfo` in the guest.
