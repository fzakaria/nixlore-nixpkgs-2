From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add support for GNOME Console
Date: Mon, 28 Mar 2022 10:50:06 +0000
Message-ID: <165975.c1080495390@nixpkgs.nixlore.dev>
In-Reply-To: <165975@nixpkgs.nixlore.dev>
References: <165975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080495390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with the following fish script and your [desktop file](https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080124826), it seems all tested emulators support argument per argument, only KGX needs the whole command as a single argument.

```fish
for termpkg in gnome.gnome-terminal mate.mate-terminal xfce.xfce4-terminal gnome-console tilix libsForQt5.konsole xterm
echo Testing $termpkg
env PATH=(nix-build -A bash)/bin:(nix-build -A coreutils)/bin:(nix-build -A $termpkg)/bin (nix-build https://github.com/jtojnar/nixpkgs/archive/glib-gnome-console.tar.gz -A glib.bin)/bin/gio launch ~/.local/share/applications/test.desktop
read foo --prompt-str="Enter to continue"
end
```
