From: "sonic2kk" <sonic2kk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Mon, 02 Sep 2024 19:52:19 +0000
Message-ID: <210018.c2325249243@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-2325249243
X-GitHub-Login: sonic2kk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I just saw this when going through my emails.

This could be because of the path of the game, it doesn't look like it contains `steamapps/common` but that it is a Steam game launch. Steam games launched from paths that don't contain `steamapps/common` are not valid, it looks like your path is `waitforexitandrun /Volumes/Games/Just Act Natural/JustActNatural.exe`. This came up before, see https://github.com/sonic2kk/steamtinkerlaunch/issues/1132#issuecomment-2199311096.

Non-Steam Games have separate logic, where we check if we have `SteamAppId` and that it is `0`, which is how we can tell Non-Steam Games apart. However in this case because this is a game purchased on Steam, it has a `SteamAppId` of `1485080` as seen in the log.

Make sure the game you are launching is in a Steam library folder, that should hopefully resolve the issue.
