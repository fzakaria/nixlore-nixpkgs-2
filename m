From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sat, 24 Dec 2022 19:34:26 +0000
Message-ID: <206559.c1364575621@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1364575621
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting via cmake `BUILD_CRASHPAD_CLIENT=OFF` _does_ make MuseScore not depend on the built crashpad executable, meaning `mscore` can execute even though `crashpad_handler` still fails.

That's a great discovery! At least this makes the application start. I managed to open some simple MS3.6 scores and view them successfully. I decided to undraft this PR, and comment near where we disable crashpad, that we consider this an upstream issue:

https://github.com/musescore/MuseScore/issues/15571

> One thing I noticed once the app starts - it defaults to `~/Documents/MuseScore4Development` folder, rather than `~/Documents/MuseScore4` like the prebuilt binary does.

Quoting our conversation from a few days ago:

> > According to [musescore/MuseScore#release-build](https://github.com/musescore/MuseScore#release-build) the setting these days is this instead:
> 
> Thanks for the suggestion. Nixpkgs' cmake setup hook sets that flag automatically. Hence `MUSESCORE_BUILD_CONFIG` can be removed. I updated the commit.

I take my words back on this, it seems `MUSESCORE_BUILD_CONFIG` is still used, see:

https://github.com/musescore/MuseScore/blob/cf7e523f726d580ba6c381936c023babd996406d/config.cmake#L32 .

> FTR, I checked and this is not buildable on darwin until we get SDK 11.3 or later. The current 11.0 is missing a few symbols in CoreMIDI. (even though they're marked macos 11+ in the apple sdk docs) Maybe it would be worth a comment on meta.platforms?

I think it'd be ideal if we'd compile musescore for Darwin using the same source, but that can happen only with effort of Darwin users. In the meantime, I'll cherry-pick the darwin update from https://github.com/NixOS/nixpkgs/pull/206614 .
