From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 04 Apr 2022 14:46:48 +0000
Message-ID: <161788.c1087650878@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1087650878
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made new version of [calamares-nixos-extensions](https://github.com/vlinkz/calamares-nixos-extensions) modules, which adds support for choosing a desktop environment from a list.

![Screenshot from 2022-04-04 10-15-46](https://user-images.githubusercontent.com/20145996/161567327-9c121580-e3c8-4c08-af63-595e0e532ba0.png)
![Screenshot from 2022-04-04 10-15-50](https://user-images.githubusercontent.com/20145996/161567358-349756f5-7754-4b3e-be7b-5cf1c8ca7e63.png)
![Screenshot from 2022-04-04 10-15-54](https://user-images.githubusercontent.com/20145996/161567387-289ba342-9c53-47a1-9ee3-5725d67fb52d.png)
![Screenshot from 2022-04-04 10-17-58](https://user-images.githubusercontent.com/20145996/161567402-86934fb5-f610-40c9-aaab-d9b3477c9cf9.png)
![Screenshot from 2022-04-04 10-18-03](https://user-images.githubusercontent.com/20145996/161567415-475d9cc4-57cd-4c71-aef2-0a71ac129ff5.png)
![Screenshot from 2022-04-04 10-18-06](https://user-images.githubusercontent.com/20145996/161567429-9477fb77-5aea-46f2-9f78-349b0bcb487c.png)
![Screenshot from 2022-04-04 10-18-10](https://user-images.githubusercontent.com/20145996/161567637-a749f56c-2877-4e50-9e60-9be9d607ff13.png)
![Screenshot from 2022-04-04 10-18-13](https://user-images.githubusercontent.com/20145996/161567655-9aa0963c-f195-4dd0-8965-275cef2b8284.png)
![Screenshot from 2022-04-04 10-18-19](https://user-images.githubusercontent.com/20145996/161567664-c844e85c-1a48-4ad3-b19d-ec04f582db54.png)

I also changed some code to add better error handling:

![Screenshot from 2022-04-03 23-03-50](https://user-images.githubusercontent.com/20145996/161568284-475d61fb-3f2d-4bb2-a4d5-6f209de7db06.png)
![Screenshot from 2022-04-03 23-04-56](https://user-images.githubusercontent.com/20145996/161568328-293e5d86-b462-4746-ab49-eee9e95c6b8e.png)

I tested the installation of each one and they should work just as expected. I uploaded a new iso for testing here: [nixos-22.05pre-git-x86_64-linux.iso](https://drive.google.com/file/d/16bg0B558_pIVqAgD_CbVPT5OaH7go_CK/view?usp=sharing)

> Also, I feel like including workarounds for bugs is a bad idea, since people will have dead code in their configurations as soon as they're fixed without knowing about it.

Completely fair, I removed all the non-default stuff not necessary for the installation to work correctly. I left in a fix for gdm autologin however, as without it a user could install gnome and gdm just would not work.

These changes definitely add more things to be tested, but I think feature-wise this is a strong starting point that should cover the needs of most desktop users
