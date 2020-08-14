From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt514.qtbase build broken on darwin
Date: Fri, 14 Aug 2020 13:30:37 +0000
Message-ID: <95199.c674075740@nixpkgs.nixlore.dev>
In-Reply-To: <95199@nixpkgs.nixlore.dev>
References: <95199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95199#issuecomment-674075740
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some digging here to see if I can help get the channel unblocked. Unfortunately I don't have a Darwin system available, so I cant write/test a patch for this.

First thing to note is that it looks like you can define the platform SDK version you want to build against according to the docs [here](https://github.com/qt/qtbase/blob/3a6d8df5219653b043bd642668cee193f563ec84/config_help.txt#L194). This may allow us to set the platform SDK version without breaking a bunch of other builds by trying to upgrade the platform SDK version.

Digging through the logs, right before erroring out it seems that there are two things that blow up:
```
> /private/tmp/nix-build-qtbase-5.14.2.drv-0/qtbase-everywhere-src-5.14.2/mkspecs/features/mac/default_post.prf:5: 'xcodeSDKInfo' is not a recognized replace function.
> Project WARNING: Qt requires at least version 10.14 of the platform SDK, you're building against version . Please upgrade.
```

Specifically, the `xcodeSDKInfo` function is not defined, and from what I can tell is entirely removed as a part of this patch:
https://github.com/NixOS/nixpkgs/blob/f9d53e78941588ef66ded0d4ee27ec5e4b514988/pkgs/development/libraries/qt-5/5.14/qtbase.patch.d/0001-qtbase-mkspecs-mac.patch#L342-L346

Where its defined [here](https://github.com/qt/qtbase/blob/c1da6347e8d3ba73de20ab8fb3e50ec3359b75ac/mkspecs/features/mac/sdk.prf#L8-L21). I don't know the history here, so this may be a non-issue, but something to look at.

The other thing of note in the logs is the line `version 10.14 of the platform SDK, you're building against version .` The empty variable for the current version *might* indicate that qt is not able to find the platform SDK version. Again, I don't know the full history here so this may be a red herring.
