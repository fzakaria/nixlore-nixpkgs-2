From: "mrjones2014" <mrjones2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord renders a black window on Wayland
Date: Sun, 14 May 2023 16:38:10 +0000
Message-ID: <159267.c1546941498@nixpkgs.nixlore.dev>
In-Reply-To: <159267@nixpkgs.nixlore.dev>
References: <159267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1546941498
X-GitHub-Login: mrjones2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For anyone who just wants it to work, here's a workaround you can put in your environment.systemPackages:
> 
> ```nix
>     # Work around #159267
>     (pkgs.writeShellApplication {
>       name = "discord";
>       text = "${pkgs.discord}/bin/discord --use-gl=desktop";
>     })
>     (pkgs.makeDesktopItem {
>       name = "discord";
>       exec = "discord";
>       desktopName = "Discord";
>     })
> ```
> 
> Remove any existing 'discord' entry, of course.


@Baughn This works for me but GNOME doesn't have an icon for Discord, any idea why or how to fix?
