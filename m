From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Sun, 27 Feb 2022 19:09:14 +0000
Message-ID: <157907.c1053649300@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1053649300
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My vulkan issue has disappeared in https://github.com/NixOS/nixpkgs/pull/157907/commits/b69cf210b67552a921c89c57a273ba1e185ff062. All my windows games work in rough accordance with protondb now.

I have a few native linux games I'm having trouble with, but the only one I can trace to anything steam-packaging-related is PixelJunk Shooter, which fails with this error message:
```
/mnt/persist/share/data/tejing/replaceable/steam/local_share_Steam/steamapps/common/Shooter/CaveShooter: symbol lookup error: /usr/lib32/libSDL2_image-2.0.so.0: undefined symbol: SDL_fmodf
```
This should, I assume, be fixed with NixOS/nixpkgs#136166 when it hits.

The following issues are most likely not steam-packaging-related, but as I can't trace the source, I can't rule it out, and I'll document them here:
- Full Bore just shows a window almost completely filled with blue while the music plays.
- Interplanetary: Enhanced Edition fails to paint the window at all, leaving behind trails from things like steam's overlay notifications once they're gone, though the music plays in the background.
- Quest of Dungeons shows a window temporarily before closing it and staying frozen in the background until killed.
- A Wizard's Lizard crashes with `../../third_party/tcmalloc/chromium/src/free_list.h:118] Memory corruption detected.` moments after opening a window.
