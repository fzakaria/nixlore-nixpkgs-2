From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: Cannot add extra options to submenu
Date: Mon, 13 Feb 2023 06:37:05 +0000
Message-ID: <215952.c1427424658@nixpkgs.nixlore.dev>
In-Reply-To: <215952@nixpkgs.nixlore.dev>
References: <215952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215952#issuecomment-1427424658
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround to add the "--unrestricted" submenu option:
```
boot.loader.grub.extraInstallCommands = ''
  sed -i 's/--class submenu {/--unrestricted --class submenu {/g' /boot/grub/grub.cfg
''
```
