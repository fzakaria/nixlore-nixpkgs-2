From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sketchybar: 2.7.1 -> 2.11.2
Date: Fri, 02 Dec 2022 01:58:31 +0000
Message-ID: <203897.c1334666743@nixpkgs.nixlore.dev>
In-Reply-To: <203897@nixpkgs.nixlore.dev>
References: <203897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203897#issuecomment-1334666743
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compile test failed https://github.com/NixOS/nixpkgs/pull/203897/checks?check_run_id=9823832728:

```
clang -std=c99 -Wall -DNDEBUG -Ofast -ffast-math -fvisibility=hidden -fno-common -target arm64-apple-macos11 src/sketchybar.m bin/alias.o bin/background.o bin/bar_item.o bin/custom_events.o bin/event.o bin/graph.o bin/image.o bin/mouse.o bin/shadow.o bin/text.o bin/message.o bin/bar.o bin/window.o bin/bar_manager.o bin/display.o bin/event_loop.o bin/group.o bin/mach.o bin/popup.o bin/animation.o bin/workspace.om bin/volume.o -o bin/sketchybar -framework Carbon -framework Cocoa -framework CoreAudio -F/System/Library/PrivateFrameworks -framework SkyLight -framework DisplayServices
ld: framework not found DisplayServices
```

Commit https://github.com/FelixKratz/SketchyBar/commit/ca15ea88fdf1b63c4c4c80452a9e6653217c6df5 introduced DisplayServices framework that's not available in nixpkgs.
