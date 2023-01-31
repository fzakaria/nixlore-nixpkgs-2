From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Tue, 31 Jan 2023 22:25:32 +0000
Message-ID: <213619.c1411152122@nixpkgs.nixlore.dev>
In-Reply-To: <213619@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#issuecomment-1411152122
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well latte-dock in it’s code has checks about what version of plasmashell it is running on. The line which was failing was this https://invent.kde.org/plasma/latte-dock/-/blob/master/plasmoid/package/contents/ui/task/TaskMouseArea.qml#L197 where it applies for plasma version < 22. Other code is used for plasma version > 23 and yet another for > 25. You can see here that they have many variables for plasma versions https://invent.kde.org/plasma/latte-dock/-/blob/master/plasmoid/package/contents/ui/main.qml#L49.

I don’t know how it works when it’s not running on plasma shell. I think it was designed around plasma in the first place. I know it can run on other shells as well but I don’t know how they do that in the code. I thought it was safe to use kbroadcastnotification since it returns the same version as plasmashell. But I can be wrong. Also using plasmashell -v did fail, I think due to the segfault.
