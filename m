From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sun, 19 Nov 2023 17:21:33 +0000
Message-ID: <238392.c1817922266@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1817922266
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a month since I last checked on this package, since no one has merged it yet. So there might be breakage perhaps, it wouldn't be the first time. I also don't remember everything so well.
But clearly looking at https://nixos.org/manual/nixpkgs/unstable/#waf-hook-variables-controlling (note: it's the manual for unstable) you have `wafInstallFlags`, and I know that it worked when I updated it last month. Also if you look at pkgs/development/tools/build-managers/waf/setup-hook.sh you indeed have a `wafInstallPhase`.

So make sure to test with unstable to see if you're still having problems building it.

> Oh, and TIL another way to avoid the zip timestamp problem is to put `ensureNewerSourcesForZipFilesHook` in `nativeBuildInputs`!

Ah nice. It's not documented in the nixpkgs manual though :p but I will try this.

EDIT: where did you find it ? I can't even find it on the internet

> Can you explain why the SDK is needed to build?

For 64bit you need it for sure. For 32bit you don't need it, because then it will just use the one that is bundled with the game you play. For example Half-Life has in its directory dlls/hl.so and cl_dlls/client.so . Those bundled libraries are compiled for 32bit since the original games are for 32bit, that's why for 64bit you can't use them and have to build the SDK. But you can also just build the SDK for 32bit and it works too. Or so I think. I've never tested it since I'm on 64bit.

> for 32 bit build, I needed to copy (prebuilt?!) vgui.so from 3rdparty/vgui_support/vgui-dev/lib

Honestly I've never really understood the business with VGUI.

Also using `nixpkgs-review` might make things easy for you to build this repo, but as with most things, I'm not sure. I will tell you the command I use to build xash3d-valve once I'm building it.
