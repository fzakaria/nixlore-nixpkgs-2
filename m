From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 16:27:49 +0000
Message-ID: <222904.c1483083234@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1483083234
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it just looks up the directory in the user config and prints it out. The desktop is special cased just to print a different default value when not found in the config.

You are absolutely correct, sorry I incorrectly stated in this thread what I invoked. Indeed, I followed your advice [here](https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1482582271) and re-added override, rebooted into new generation into Plasma, - there were no dirs, also no `~/.config/user-dirs.dirs` - and after I manually invoked `xdg-user-dirs-update` these folders appeared, `~/.config/user-dirs.dirs` also appeared.

> I doubt that it is the case. Most likely, xdg-user-dirs-update already wrote to ~/.config/user-dirs.dirs so further changes to the defaults will be ignored, as expected by xdg-user-dirs.

Thats the problem - `~/.config/user-dirs.dirs` is not created, with override its also not created. Only manually invoking `xdg-user-dirs-update` appears. This is under Plasma. 
I think the reason why Plasma behaves like that is that not everyone wants those in home directory and lone "Desktop" folder suffices for Plasma, so the switch what to create might be of use.
On systems with users with different preferances, once could limit it to Desktop-only, so those users who wish it, should then add `xdg-user-dirs-update` manually to DE autostart.
