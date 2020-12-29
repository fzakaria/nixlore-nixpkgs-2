From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We should make all .desktop files executable
Date: Tue, 29 Dec 2020 20:06:52 +0000
Message-ID: <107826.c752224979@nixpkgs.nixlore.dev>
In-Reply-To: <107826@nixpkgs.nixlore.dev>
References: <107826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107826#issuecomment-752224979
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If  `*.desktop` files are executable, `systemd-xdg-autostart-generator` will complain about them like this in case they're copied/symlinked to `$XDG_CONFIG_HOME/autostart` or present in `$XDG_CONFIG_DIRS/autostart`:
```
Dec 25 21:26:53 moria systemd-xdg-autostart-generator[857]: Configuration file /home/eliasp/.config/autostart/org.kde.yakuake.desktop is marked executable. Please remove executable permission bits. Proceeding anyway.
```
