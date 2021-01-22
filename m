From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 18:36:18 +0000
Message-ID: <100655.c765608537@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765608537
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What I was going to write (now obsolete)

I've just done the replacing of bundled libraries I mentioned, and it worked. This is not a full solution nor proof that there aren't any more problems, but should allow further testing. To test it, run

```sh
find ~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/lib/x86_64-linux-gnu -type f -exec patchelf --set-rpath '$ORIGIN' {} \;
```

in a shell with patchelf available. Then, build the new version of `nixos-buildable`, perform the copy from the result folder again, and it _should_ now run. If Steam reports the game is running, but it isn't, go to `~/.steam/root/steamapps/compatdata/(appid)`, back it up (there should be anything important in there, but but even so) and delete it. Then relaunch the game. It will probably perform "first time setup", and run properly then.

Again, this is entirely temporary.

## New thoughts after @smcv's comment

> No, we can't really add RUNPATHs to those bundled libraries

This won't be necessary, I just found where I got things wrong.

> However, it shouldn't be necessary to add RPATHs or RUNPATHs to them, because the RPATH in the binaries is enough to get our bundled libraries used

The problem with my build is that, despite having copied the binaries `RPATH` as it should be, I accidentally added the value to _`RUNPATH`_ instead, which doesn't affect subsearches. My bad. I will replace with proper `RPATH` shortly.

> That reasoning doesn't really apply if you build your own binary copy of all of pressure-vessel against a newer version of GLib, but that's not really something we are ever going to be able to support.

Yes, and there isn't a need for you to support it either. This is just for testing. No version of nixpkgs I could find uses 2.32.3 glib, I tried to build it myself, and was met with many errors. However, after changing to `RPATH`, everything seems to work, even the versioning issue is missing.

> After I've done some preliminary review to check that your branch looks reasonable, I can get the steamos.cloud build system to prepare a more portable build for you, but that'll have to wait until I have enough time available.

Yes, that would be the best test. And no need for too much haste, I personally can work on this like so just because I'm on vacation. If I weren't, I would undoubtedly not be in the stage of proposing anything yet.
