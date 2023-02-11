From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Sat, 11 Feb 2023 23:10:16 +0000
Message-ID: <210018.c1426895472@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-1426895472
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having this issue as well. Some games, like The Outer Worlds, have poor ultrawide support, but there usually exist community made fixes for this. For The Outer Worlds there is a small program that you can run alongside the main game that fixes the aspect ratio while the game is running.

I was trying to use steamtinkerlaunch to get the game to run alongside it, as there is an option to fork a custom command inside the proton prefix upon game launch. I used the workaround by @jakehamilton to get the the `steamtinkerlaunch` window to pop up, but it fails to create the custom process upon launch.

```
/home/romatthe/.local/share/Steam/compatibilitytools.d/SteamTinkerLaunch/steamtinkerlaunch: line 6814: xdotool: command not found
```

[That seems to be a very innocent line of code](https://github.com/sonic2kk/steamtinkerlaunch/blob/v12.0/steamtinkerlaunch#L6814), but clearly it's failing to launch `xdotool` there. 

I know VERY little about this subject unfortunately, but I do know that the new Steam Linux runtime does automatically run inside a bubblewrap container when launched, including those that run on top of Wine/Proton. Is there a possibility that because of the way NixOS differs in terms FHS that some paths aren't correctly mounted inside the bubblewrap environment? I've had a similar issue with NixOS and the inability to run `gamescope` as a launch option from Steam, because the `gamescope` cannot be found during execution.

I'm more than happy to provide additional logging for this, but it's not super easy. But the logs kept in the `steamtinkerlaunch` config directory are a little odd. Anything specific I could look for here?
