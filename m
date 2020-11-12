From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty tests fail on Darwin
Date: Thu, 12 Nov 2020 22:01:38 +0000
Message-ID: <103638.c726366487@nixpkgs.nixlore.dev>
In-Reply-To: <103638@nixpkgs.nixlore.dev>
References: <103638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103638#issuecomment-726366487
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* It fails every time.
* These commands don't echo visible characters.
* The output with `--debug-font-fallback` is:

```
[317 16:58:40.902534] Preloaded font faces:
[317 16:58:40.902566] normal face: /Library/Fonts/InputMonoNarrow-Light.ttf
[317 16:58:40.902576] bold face: /Library/Fonts/InputMonoNarrow-Medium.ttf
[317 16:58:40.902584] italic face: /Library/Fonts/InputMonoNarrow-LightItalic.ttf
[317 16:58:40.902592] bi face: /Library/Fonts/InputMonoNarrow-MediumItalic.ttf
```

* The output with `--config NONE --debug-font-fallback` is:

```
    [317 16:40:36.648270] Preloaded font faces:
    [317 16:40:36.648303] normal face: /System/Library/Fonts/Menlo.ttc
    [317 16:40:36.648312] bold face: /System/Library/Fonts/Menlo.ttc
    [317 16:40:36.648321] italic face: /System/Library/Fonts/Menlo.ttc
    [317 16:40:36.648328] bi face: /System/Library/Fonts/Menlo.ttc
```

None of the fonts have this character, at least in Font Book, if I paste "x\U0010FFFFx", the fonts render like so:

![Screen Shot 2020-11-12 at 4 51 46 PM](https://user-images.githubusercontent.com/147284/99000487-5cfcc400-2507-11eb-9546-11ad2b73da82.png)

However, in the kitty that I just built (disabling the tests), it looks like this:

![Screen Shot 2020-11-12 at 4 52 48 PM](https://user-images.githubusercontent.com/147284/99000585-8289cd80-2507-11eb-97f2-79ddbff6bb9f.png)

Just checked by running a few old builds of kitty from the store, and none of them print a character.

Trying the patch next.
