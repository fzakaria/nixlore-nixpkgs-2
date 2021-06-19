From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraHwdb rules that worked on NixOS 20.09 no longer work on 21.05
Date: Sat, 19 Jun 2021 21:08:10 +0000
Message-ID: <127443.c864463830@nixpkgs.nixlore.dev>
In-Reply-To: <127443@nixpkgs.nixlore.dev>
References: <127443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127443#issuecomment-864463830
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out this was caused by PEBKAC :facepalm: . Very sorry for the noise! I'll close this issue now. Read further if you're interested in what exactly the problem was...

After some more poking around I found that the settings are actually being applied correctly in a VT (as your test shows), and failing only in the graphical environment. (This was true even with my particular keyboard identifiers based on `evdev:input:...`, so that wasn't the problem.)

Digging further, I found that immediately after running `udevadm trigger` in a terminal, the key swaps appeared to be in effect, but as soon as I switched focus to another window or tab (my terminal emulator, Konsole, has a tabbed interface), the key swaps seemed to be getting undone by something, and they didn't come back until I ran `udevadm trigger` again.

Hunting through `journalctl -f` I happened to notice some warning messages from `xmodmap` (!) if I happened to be holding a modifier key like Shift or Alt for more than a couple seconds while changing focus between windows or tabs right after running `udevadm trigger`...

Then I realized there was an ancient `~/.Xmodmap` file in my homedir, which I used to use ages ago to perform the same swaps that I'm now doing with hwdb. Apparently something has changed in some component of my desktop environment in 21.05 (I guess some component of KDE) so that xmodmap settings are cleaned and reloaded from `~/.Xmodmap` every time focus is changed, or something. (Could also be an interaction with my Japanese input method editor, which has the ability to change input contexts on window refocus, though I have that turned off.) In 20.09, afaik that file was never loaded automatically, and even years ago when I was actually using it, I had to manually trigger it by running `xmodmap` in a terminal...

And of course, since the key swaps are self-inverting, applying them twice (once from the hwdb rules and once from xmodmap) would cancel out... :facepalm: I deleted the file and now everything works perfectly.

Sorry again for the noise!
