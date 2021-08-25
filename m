From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Wed, 25 Aug 2021 21:53:15 +0000
Message-ID: <125545.c905901790@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-905901790
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using strace I found that it accesses a bunch of files, including these three:

```
~/.config/plasma-nm
~/.config/plasmarc
~/.config/kdeglobals
```

The first file is the only specific to the network manager applet, and barely contains anything on my computer. Maybe the networks stored by NetworkManager are the issue that the applet gets via dbus I presume? They are stored in `/etc/NetworkManager/system-connections/`, including the user specific ones. The user specific networks have a `permissions=user:username:;` like name inside. Maybe newer plasma-nm can't handle some stored networks?
