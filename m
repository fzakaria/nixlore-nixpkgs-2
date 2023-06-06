From: "patrickaldis" <patrickaldis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nyxt: 2.2.4 -> 3.1.0
Date: Tue, 06 Jun 2023 09:23:01 +0000
Message-ID: <235095.c1578277248@nixpkgs.nixlore.dev>
In-Reply-To: <235095@nixpkgs.nixlore.dev>
References: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095#issuecomment-1578277248
X-GitHub-Login: patrickaldis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just playing around with this PR, and everything runs great, but I realised that I get a lot of warnings in the console about portals:
```
(WebKitWebProcess:2): Gdk-WARNING **: 10:13:29.316: Failed to read portal settings: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
```
And noticed that the portal location is pointing to `/org/freedeskop/portal/desktop` rather than a store location. You should be able to reproduce this by fullscreening a video, the browser should attempt to use portals to inhibit sleep.

Is this an issue on my side that I don't have the right desktop portal installed, or should this point to a store path?

Thanks for all the great work!
