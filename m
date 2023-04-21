From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Fri, 21 Apr 2023 12:06:00 +0000
Message-ID: <226355.c1517721666@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1517721666
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blitz the relevant part of your session traffic is:

```raku
method call time=1682074354.761104 sender=:1.136 -> destination=:1.9 serial=58 path=/org/gnome/SessionManager; interface=org.gnome.SessionManager; member=Inhibit
   string "org.gnome.Boxes"
   uint32 0
   string "Downloading media"
   uint32 0
error time=1682074354.761733 sender=:1.9 -> destination=:1.136 error_name=org.gnome.SessionManager.GeneralError reply_serial=58
   string "Invalid inhibit flags"
error time=1682074354.761754 sender=:1.9 -> destination=:1.136 error_name=org.freedesktop.DBus.Error.UnknownMethod reply_serial=58
   string "Method Inhibit is not implemented on interface org.gnome.SessionManager"

# Here it probably crashed
signal time=1682074355.065398 sender=org.freedesktop.DBus -> destination=:1.9 serial=20 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.9"
signal time=1682074355.065513 sender=org.freedesktop.DBus -> destination=(null destination) serial=145 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.9"
   string ":1.9"
   string ""
```
