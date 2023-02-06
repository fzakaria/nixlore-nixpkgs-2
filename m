From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Mon, 06 Feb 2023 12:07:08 +0000
Message-ID: <212828.c1418977647@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1418977647
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure.
1. Install the latte-dock package
2. Open latte-dock. There will be a org.kde.latte-dock.desktop in the nix store path/share/applications that should appear in your application launcher. For more verbosity, run `latte-dock -d`
3. You will see the default layout for latte-dock appear at the bottom of the screen
![image](https://user-images.githubusercontent.com/10415894/216966248-a5036f60-1f30-4bc9-a0bc-c0578138e851.png)
By default it has in my case Firefox, Dolphin, and a clock widget. I don't know if it will show your default browser and file manager instead.
4. It will auto-hide if a windows covers its area.
5. Any app that you open should also appear there (eg. a terminal emulator)
6. Clicking on an icon of an app that is not already open should open a new instance
7. Clicking on an icon of an app that is already open should show that windows if there is only one. If there are more than one, it should show an option to chose the window.

At point 6 or 7 in NixOS currently nothing happens and we get in the log `latte-dock -d`
```
[Warning : 1:31:04.614614] - "file:///nix/store/041wmy35j2h9rchm50lqrqfrbl28v792-latte-dock-unstable-2022-09-06/share/plasma/plasmoids/org.kde.latte.plasmoid/contents/ui/task/TaskMouseArea.qml:194: TypeError: Property 'canPresentWindows' of object Backend(0x213e3f0) is not a function"
[Warning : 1:38:00.355355] - "file:///nix/store/041wmy35j2h9rchm50lqrqfrbl28v792-latte-dock-unstable-2022-09-06/share/plasma/plasmoids/org.kde.latte.plasmoid/contents/ui/task/TaskMouseArea.qml:194: TypeError: Type error"
[Warning : 1:39:04.055055] - "file:///nix/store/041wmy35j2h9rchm50lqrqfrbl28v792-latte-dock-unstable-2022-09-06/share/plasma/plasmoids/org.kde.latte.plasmoid/contents/ui/task/SubWindows.qml:55: ReferenceError: LegacyWinIdList is not defined"
```
which is due to https://invent.kde.org/plasma/latte-dock/-/blob/master/declarativeimports/core/environment.cpp#L65 in latte-dock (see https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1407772354)
