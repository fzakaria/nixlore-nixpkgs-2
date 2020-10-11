From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible (?) to customise DBus system config
Date: Sun, 11 Oct 2020 04:13:17 +0000
Message-ID: <100205.c706647139@nixpkgs.nixlore.dev>
In-Reply-To: <100205@nixpkgs.nixlore.dev>
References: <100205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100205#issuecomment-706647139
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could easily just allow a `system-local.conf` and maybe have an option for it.
This is what's in the upstream config, which we actually merge with our modifications https://gitlab.freedesktop.org/dbus/dbus/-/blame/master/bus/system.conf.in#L142

This is how it looks on my system at that line
```
  <!-- This is included last so local configuration can override what's 
       in this standard file -->


```
entirely missing :grin:

So maybe `make-system-conf.xsl` is removing it somehow.
