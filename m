From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Tue, 23 Mar 2021 02:02:22 +0000
Message-ID: <116549.c804526487@nixpkgs.nixlore.dev>
In-Reply-To: <116549@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#issuecomment-804526487
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The particular instance I was working against was internal to kwin:

 - https://invent.kde.org/plasma/kwin/-/blob/86c6066551ab536e2bd20f719a8f19578aad0cb0/wayland_server.cpp#L153

Where you can see it uses `client->executablePath()`. It uses the executable path for the wayland client to lookup the desktop file, to ascertain whether the client has elevated privileges or not.

Logs from the kde-plasmamobile IRC channel:
```
[19:46:14] <bshah|matrix> So for some reason kwin can not read/find desktop file of plasmashell
[19:46:53] <bshah|matrix> And then it just assumes it to be normal executable and doesn't announce the plasmashell interface to it.
[19:47:53] <samueldr> sounds somewhat plausible
[19:48:10] <samueldr> I'll eat then dig into kwin to see if your suppositions are plausible
[19:48:17] <bshah|matrix> samueldr: how hard it is to test kwin patches for you?
[19:48:30] <bshah|matrix> We can dumb patch this and see if this works.
[19:48:38] <samueldr> relatively trivial
[19:48:47] <samueldr> it's easy to apply, it needs to rebuild
[19:52:56] <bshah|matrix> https://invent.kde.org/plasma/kwin/-/blob/Plasma/5.21/wayland_server.cpp#L150 try shorting rest of code down here by doing early `return true;` here
```
`bshah` helped me find a place to work from and figure out where the issue was.
```
[20:54:19] <bshah|matrix> samueldr: https://phabricator.kde.org/D22571
[20:55:02] <samueldr> thanks, that will help putting a name on things
[20:56:13] <samueldr> should I have seen "Interace [...] not in X-KDE-Wayland-Interfaces of [...]" in the error logs?
[20:56:20] -*- samueldr tries again without the fix
[21:03:47] <samueldr> oh, indeed, a lot of "interface [...] not in X-KDE-Wayland-Interfaces of [...]" in the log
```
Then I extrapolated from there, figuring out where it went wrong. Traced it to `service_util` which I guess would be used in other places to sniff out a process.
