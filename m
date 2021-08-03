From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glimpse fails to launch: "GEGL operation missing"
Date: Tue, 03 Aug 2021 20:38:12 +0000
Message-ID: <132405.c892149497@nixpkgs.nixlore.dev>
In-Reply-To: <132405@nixpkgs.nixlore.dev>
References: <132405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132405#issuecomment-892149497
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using i3wm (with no separate desktop manager); I installed Glimpse by adding it to environment.systemPackages in `/etc/nixos/configuration.nix`, I don't think there's any chance I did anything special with overlays there. I can't think of anything else I've done that might have affected this – I only installed NixOS a few days ago. I do have Home Manager installed, so I guess is it possible that something I've installed via that is causing a problem? (I don't have that much stuff installed, though, I don't think.) `/` on my system is a tmpfs, so if something put a file outside of /nix or /home on install and is expecting it to still be there then it'll be unhappy, but I think I tried running Glimpse immediately after installing it with `nixos-rebuild switch` and it didn't work even then, so it shouldn't be anything related to that.

Deleting `~/.config/Glimpse` changes the icon in the popup, which is weird, it looks like this if that directory isn't present at statup:

![image](https://user-images.githubusercontent.com/9433472/128081643-003140e0-d1f3-4ec2-9530-ee1d24cbb6d8.png)

and like this if I leave the directory there:

![image](https://user-images.githubusercontent.com/9433472/128081729-0e81a9b0-5a7d-4e4c-bb24-91f4b421a6a3.png)

but nothing else seems to change. (I noticed there's a `gegl-0.4` directory in `~/.cache` and `~/.local/share`, but removing it doesn't seem to do anything.)
