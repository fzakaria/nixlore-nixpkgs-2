From: "sandangel" <sandangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add option to configure monitors.xml
Date: Mon, 23 May 2022 07:26:30 +0000
Message-ID: <107850.c1134286082@nixpkgs.nixlore.dev>
In-Reply-To: <107850@nixpkgs.nixlore.dev>
References: <107850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107850#issuecomment-1134286082
X-GitHub-Login: sandangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the file already in `~/.config/monitors.xml`. But the display was not correct at GDM login screen. that's why I would prefer an option to config GDM resolution.

This is what I have ended up with:
```
  systemd.tmpfiles.rules = [
    ''f+ /run/gdm/.config/monitors.xml - gdm gdm - <monitors version="2"><configuration><logicalmonitor><x>0</x><y>0</y><scale>2</scale><primary>yes</primary><monitor><monitorspec><connector>Virtual-1</connector><vendor>unknown</vendor><product>unknown</product><serial>unknown</serial></monitorspec><mode><width>4112</width><height>2572</height><rate>60.005760192871094</rate></mode></monitor></logicalmonitor></configuration></monitors>''
  ];
```
Using the symlink approach, I still see the link under root user, that's why I use `f+` to have that under `gdm` user.
