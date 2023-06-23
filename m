From: "vitormmatos" <vitormmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_with_de?= =?utf-8?q?ad_keys"_keyboard_layout?=
Date: Fri, 23 Jun 2023 16:28:15 +0000
Message-ID: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415
X-GitHub-Login: vitormmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'ç' does not work anymore on "US, intl., with dead keys" keyboard layout

On US, intl., with dead keys keyboard layout, press the single quote char and c after.
'+c=ć
'+c=ç (old way)

It's a pain for people like me in Brazil that use an US keyboard.
This issue also happens on Pop!_OS, Vanilla OS and Garuda Linux on those same layouts.

There are workarounds on those systems like this one:

> sudo vim /usr/lib/x86_64-linux-gnu/gtk-3.0/3.0.0/immodules.cache

> sudo vim /usr/lib/x86_64-linux-gnu/gtk-2.0/2.10.0/immodules.cache

> On both, find the lines starting with "cedilla" "Cedilla" and add :en to the line. Something like this:

> "cedilla" "Cedilla" "gtk30" "/usr/share/locale" "az:ca:co:fr:gv:oc:pt:sq:tr:wa:en"

> Change the Compose file:

> sudo sed -i /usr/share/X11/locale/en_US.UTF-8/Compose -e 's/ć/ç/g' -e 's/Ć/Ç/g'

> Instruct the system to load the cedilla module:

> Add those lines to /etc/environment:

> GTK_IM_MODULE=cedilla
> QT_IM_MODULE=cedilla

> Reboot and you are done. 

Still, since Nix folder structure is quite different I have no idea how to make a workaround similar to this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239415
