From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Thu, 26 Jan 2023 05:32:55 +0000
Message-ID: <210018.c1404581147@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-1404581147
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried using `steamtinkerlaunch` for the first time and, I'll have to admit, the process was a bit confusing. Out of the box I ran into the same issue you had. I setup the compatibility tool using `steamtinkerlaunch compat add`, but I believe your method of linking to current-system is more correct and _should_ work.

I configured my game to use Steam Tinker Launch as the Steam Play compatibility tool and it would exit almost immediately. I ran Steam from the terminal to watch the logs and it seems that Steam Tinker Launch is doing something weird with how it is looking for programs it depends on. It claimed to not have things like `xdotool` available and that was causing an early exit. I updated the global config `~/.config/steamtinkerlaunch/global.conf` with the following:

```diff
## Skip dependency check for internally used programs
-SKIPINTDEPCHECK="0"
---
## Skip dependency check for internally used programs
+SKIPINTDEPCHECK="1"
```

That finally allowed the program to launch. The game would open and work fine, but with only this change Vortex failed to install and start. It turns out that a similar issue is stopping `steamtinkerlaunch` from finding Yad. I killed Steam and opened a new shell with `nix shell nixpkgs#yad`, then launched Steam from within this environment. After that everything worked great and I was able to successfully mod and play a game (Project Wingman).

I'm not quite sure why it's having issues finding certain programs.
