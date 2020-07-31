From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Fri, 31 Jul 2020 20:48:06 +0000
Message-ID: <94375.c667350011@nixpkgs.nixlore.dev>
In-Reply-To: <94375@nixpkgs.nixlore.dev>
References: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375#issuecomment-667350011
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think dbus-launch and DBUS_SESSIONBUS_ADDRESS are deprecated or will soon be.
I start the bus and user session like this
```
dbus-daemon --session --address="unix:path=/run/user/$(id -u)/bus" &
systemctl --user import-environment DISPLAY XAUTHORITY
systemctl --user start graphical-session.target
```
