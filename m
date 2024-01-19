From: "tomsjansons" <tomsjansons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris wines can't open browser links with KIO Client
Date: Fri, 19 Jan 2024 20:55:56 +0000
Message-ID: <235995.c1901101791@nixpkgs.nixlore.dev>
In-Reply-To: <235995@nixpkgs.nixlore.dev>
References: <235995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235995#issuecomment-1901101791
X-GitHub-Login: tomsjansons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was suffering from the same problem with Brave and took me ages to figure this one out but there is a workaround - the problem is caused by perms on the .dekstop file.
TLDR: copy your desktop file to `~/.local/share/applications`, this should have the right perms and the URLs will start to work

Long explanation - I noticed that Firefox worked, but Brave did not. Looking at `journalctl -f` I saw errors about permissions
![logs](https://github.com/NixOS/nixpkgs/assets/1428917/7cea0a46-f644-41ac-b589-2c368ffbc2d2)
Depending on if Brave is installed for user or system wide, the location will differ. Find the location, follow the symlink and find the desktop files in the nix store
I compared Firefox and Brave desktop files to see that they indeed had different perms
![firefox](https://github.com/NixOS/nixpkgs/assets/1428917/56d57742-e0c2-434f-99f5-6acbb7e43f7b)
![brave](https://github.com/NixOS/nixpkgs/assets/1428917/a935fd8e-0b3f-4c87-9df8-32fb0774955d)
you can now copy your Brave/Vivaldi desktop file to your home, adjust perms as necessary (I didn't need to) and fingers crossed it works!
