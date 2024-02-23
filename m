From: "lucasshiva" <lucasshiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_wit?= =?utf-8?q?h_dead_keys"_keyboard_layout?=
Date: Fri, 23 Feb 2024 03:17:33 +0000
Message-ID: <239415.c1960677887@nixpkgs.nixlore.dev>
In-Reply-To: <239415@nixpkgs.nixlore.dev>
References: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415#issuecomment-1960677887
X-GitHub-Login: lucasshiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same thing happens in Arch Linux. I fix it by modifying the `.XCompose` file and remapping the key.

In NixOS, since I'm using `home-manager`, I place the following somewhere in my `home.nix` file:
```nix
home.file.".XCompose".text = ''
  include "%L"

  <dead_acute> <C> : "Ç"
  <dead_acute> <c> : "ç"
'';
```
That was enough for me. However, the [Arch Wiki page](https://wiki.archlinux.org/title/Xorg/Keyboard_configuration#Key_combinations) says that we may need to configure the graphical environment variable `GTK_IM_MODULE=xim` and/or `XMODIFIERS="@im=none"`.
