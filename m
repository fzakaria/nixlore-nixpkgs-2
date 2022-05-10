From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Network setup and keyboard layout
Date: Tue, 10 May 2022 02:44:59 +0000
Message-ID: <172134.c1121827706@nixpkgs.nixlore.dev>
In-Reply-To: <172134@nixpkgs.nixlore.dev>
References: <172134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172134#issuecomment-1121827706
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic network rechecking will be part of the upcoming calamares 3.30. See https://github.com/calamares/calamares/issues/1924 for context.

As for the keyboard, seems to be that the keyboard module is not setting the default gnome keyboard, rather only the X keyboard, so as it is using Wayland, it is not receiving the change. I'll see if perhaps patching calamares to change the gnome configuration might fix it. If you have any easier ideas on how to fix this let me know. Currently, the module uses the `setxkbmap` command to set the keyboard.

![Screenshot from 2022-05-09 22-41-55](https://user-images.githubusercontent.com/20145996/167532161-ae66cc01-d180-495a-94d9-bf880a468043.png)
