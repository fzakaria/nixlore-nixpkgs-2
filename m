From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 22 Sep 2024 09:15:59 +0000
Message-ID: <238386.c2366272301@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2366272301
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "--ro-bind", tzdir, "/usr/share/zoneinfo",
> 
> If I understand it right, it attempts to mount the TZDIR directory below /usr/share/zoneinfo

My understanding is it's linking the path of `$TZDIR` (instead of `/usr/share/zoneinfo` on host) to `/usr/share/zoneinfo` inside bubblewrap, not passing `$TZDIR` environment variable into it (I don't see the relevant code. However this may have been implemented elsewhere)
