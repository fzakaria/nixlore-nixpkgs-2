From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 12 Jul 2022 02:03:58 +0000
Message-ID: <179323.c1181228685@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1181228685
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experienced the same, and I believe it might be a launcher issue as well. From what I understand, the Minecraft launcher is responsible for pre-fetching Java libraries (which makes sense, given the error message posted by @Stunkymonkey ). Unfortunately, it looks like the version of the launcher within the derivation is the most recent that can be fetched with a reproducible build.

In [`pkgs/games/minecraft/default.nix`](https://github.com/NixOS/nixpkgs/blob/d632b9657c7dd5c994e5cdf0bc71cb016f63efa1/pkgs/games/minecraft/default.nix#L94), the format for fetching the launcher is `"https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_${version}.tar.gz"` with `version = 2.1.1441`. [Here](https://minecraft.fandom.com/wiki/Launcher_version_history#2.3.240) is a link to the Minecraft wiki pages listing all launcher versions, with the most recent as of writing being `2.3.280`. For some odd reason, it looks like `https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_2.2.1441.tar.gz` is valid but `https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_2.3.280.tar.gz` 404's.

The actual [Minecraft launcher download page](https://www.minecraft.net/en-us/download) for Linux just uses the URL `https://launcher.mojang.com/download/Minecraft.tar.gz` to download the most recent version. This unfortunately doesn't have a version tag, so it's not possible to reproduce builds with that download link.

When the client is run, there's a popup about updating the client with a clickable link (see img)
![Screenshot_2022-07-11_18-57-38](https://user-images.githubusercontent.com/30942198/178401103-d6af09e9-2237-4625-a311-c00eba8c0cd7.png)
...which could be useful if it manually downloads the libraries instead. Unfortunately, when I click the link I see the following error in the logs: 
```
sh: line 1: /usr/bin/xdg-open: No such file or directory
```
So, it looks like a patch might be necessary regardless. I've tried `grep`ing through the launcher `.tar.gz` archives and binaries but I've yet to find where/how `xdg-open` is being called. Not sure where to go from there.
