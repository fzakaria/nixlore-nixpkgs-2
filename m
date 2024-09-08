From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 08 Sep 2024 08:30:31 +0000
Message-ID: <238386.c2336597435@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2336597435
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/usr/share/zoneinfo is the directory where the Flatpak environment org.freedesktop.Platform provides the timezone files. 

```
$ flatpak run --command=bash --devel org.freedesktop.Platform
[📦 org.freedesktop.Platform ~]$ ls /usr/share/zoneinfo
Africa	   Asia       CET	(etc..)
```

and if I start Kodi with 
`
flatpak run --unset-env=TZDIR tv.kodi.Kodi
`

it also displays the right time. So I think the issue is that the TZDIR env variable is inherited from Nix environment
