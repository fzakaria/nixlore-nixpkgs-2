From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add commandLineArgs
Date: Mon, 22 Aug 2022 02:40:51 +0000
Message-ID: <187764.c1221726359@nixpkgs.nixlore.dev>
In-Reply-To: <187764@nixpkgs.nixlore.dev>
References: <187764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187764#issuecomment-1221726359
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that setting custom commandLineArgs breaks VSCode's ability to open specified files/directory. A workaround is also adding the `-w` flag in commandLineArgs, e.g. `vscode.override { commandLineArgs = "--touch-events -w"; }`.

So strange :confused: 

### Update
The issue only seems to exist when commandLineArgs is set to "--touch-events" and `NIXOS_OZONE_WAYLAND` is not set. Some extra argument passed after `--touch-events` would be a workaround. 

Testing without setting commandLineArgs:

```command
$ code --touch-events some/random/dir
(opens the previous directory)

$ code -w --touch-events some/random/dir
(opens the previous directory)

$ code --touch-events -- some/random/dir
(opens the specified directory, as expected)

$ code --touch-events -w some/random/dir
(opens the specified directory, as expected)

$ code --touch-events --disable-gpu some/random/dir
(opens the specified directory, as expected)

$ env NIXOS_OZONE_WL=1 code --touch-events some/random/dir
(opens the previous directory)
```
