From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 29 Apr 2022 06:08:42 +0000
Message-ID: <161788.c1112907288@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1112907288
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So did some tests of the installer on my Dell XPS 9550, and came to some weird results. GNOME ISO worked fine out of the box, had to change some settings to fix HiDPI scaling, but will push changes that fix the out-of-the-box experience with that.

But then when testing KDE I had an issue with the Nouveau driver segfaulting, so rather than SDDM, I was dropped into a TTY. Testing the ISO on my AMD CPU, Nvidia GPU desktop worked just fine, so unsure why exactly it didn't work. Regardless it's not specific to calamares changes, I created an issue here: https://github.com/NixOS/nixpkgs/issues/170856. Log is here if anyone knows what's going on: https://gist.github.com/vlinkz/62e48c55793402d98746b92ad50ccea8. A simple `modprobe -r nouveau` temporarily fixed issues. Even when I did manage to get KDE to run, even with `services.xserver.displayManager.sddm.enableHidpi` `services.xserver.desktopManager.plasma5.useQtScaling` enabled, everything was super tiny, although not unusable.

Other than that installation went smoothly. I had my girlfriend, a mostly Mac user, try the installation, with me only interjecting to make sure she didn't delete my primary partitions, and she was able to install it just fine. She ended up choosing the Pantheon Desktop since it looked most similar to Mac, but overall it went well. The only other issue was after installation the nouveau issue popped up again, refusing to start `lightdm`, but everything else about the installation worked as expected and seemed intuitive to her.
