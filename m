From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] saber: init at 0.3.15
Date: Thu, 17 Nov 2022 01:18:19 +0000
Message-ID: <201075.c1317917283@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075#issuecomment-1317917283
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A big issue currently is that flutter downloads whatever the latest version there is of the sdk (there are other parts of the SDK that are fetched, like linux-x64 tools), so what I did was basically generate a vendorHash just before merge and then somehow get it to be cached. I only realized afterwards that linux-x64 tools, etc get updated without any lockfile to control it afaik. It should be possible to fetch the extra stuff beforehand and then make flutter use it via symlinks, but that's more complicated.
> 
> Also I don't know if any of the flutter upgrades introduced non-determinism again, this could also be the cause of the issue, as flutter and dart like to put timestamps everywhere.

It actually [looks like](https://github.com/flutter/flutter/blob/3.3.8/packages/flutter_tools/lib/src/cache.dart#L928) the tools are pinned to the engine version.

This can be seen with `flutter precache -v` also, as the artifact URLs are printed and they clearly contain an engine hash corresponding to the Flutter version.

The non-determinism in the build output is more of an issue, though. I wonder, while the intermediate build files may contain dates and things, what about the final built artifacts? Could it be possible to download the sources and build the app in one derivation, with a known final binary hash?
